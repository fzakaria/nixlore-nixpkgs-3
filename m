From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixosTests.clarissa: init
Date: Fri, 27 Sep 2019 15:48:26 +0000
Message-ID: <69660.patch.b980b0ff17f2@nixpkgs.nixlore.dev>
In-Reply-To: <69660@nixpkgs.nixlore.dev>
References: <69660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69660/commits/b980b0ff17f2fa67aff996140fe7c0b255fb66f4
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                  |  1 +
 nixos/tests/clarissa.nix                   | 40 ++++++++++++++++++++++
 pkgs/tools/networking/clarissa/default.nix |  3 ++
 3 files changed, 44 insertions(+)
 create mode 100644 nixos/tests/clarissa.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 37e005f128a2..423161c11c05 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -202,6 +202,7 @@ in {
   cinnamon = handleTest ./cinnamon.nix {};
   cinnamon-wayland = handleTest ./cinnamon-wayland.nix {};
   cjdns = handleTest ./cjdns.nix {};
+  clarissa = handleTest ./clarissa.nix {};
   clatd = handleTest ./clatd.nix {};
   clickhouse = handleTest ./clickhouse.nix {};
   cloud-init = handleTest ./cloud-init.nix {};
diff --git a/nixos/tests/clarissa.nix b/nixos/tests/clarissa.nix
new file mode 100644
index 000000000000..202a97c96f41
--- /dev/null
+++ b/nixos/tests/clarissa.nix
@@ -0,0 +1,40 @@
+import ./make-test-python.nix ({ pkgs, ...} : {
+  name = "clarissa";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ evils ];
+  };
+
+  nodes.censusTaker = { pkgs, ... }: {
+    environment.systemPackages = [ pkgs.clar ];
+    services.clarissa = {
+      enable = true;
+      extraOptions = "-vvv";
+    };
+    # required to get the hostname etc. of the other node
+    # unclear why that's not needed on the other node
+    networking = {
+      useDHCP = false;
+      useNetworkd = true;
+    };
+  };
+
+  nodes.hannibal = { pkgs, ... }: { environment.systemPackages = [ pkgs.iputils ]; };
+
+  testScript =
+    ''
+      start_all()
+      censusTaker.wait_for_unit("multi-user.target")
+      hannibal.wait_for_unit("multi-user.target")
+
+      # ensure censusTaker first sees a packet from hannibal
+      hannibal.wait_until_succeeds("ping -4c 1 censusTaker")
+
+      # check if censusTaker saw hannibal
+      # TODO: check for the actual MAC and IP address
+      censusTaker.succeed("clar show | tee /dev/stderr | grep -q 'hannibal'")
+
+      hannibal.shutdown()
+      censusTaker.shutdown()
+    '';
+})
+
diff --git a/pkgs/tools/networking/clarissa/default.nix b/pkgs/tools/networking/clarissa/default.nix
index 0ac0f624e680..e866d615b3a5 100644
--- a/pkgs/tools/networking/clarissa/default.nix
+++ b/pkgs/tools/networking/clarissa/default.nix
@@ -2,6 +2,7 @@
 , fetchFromGitLab
 , libpcap, perl
 , asciidoctor
+, nixosTests
 }:
 
 stdenv.mkDerivation rec {
@@ -32,6 +33,8 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
 
+  passthru.tests = nixosTests.clarissa;
+
   meta = with lib; {
     description = "Near-real-time network census daemon";
     longDescription = ''
