From: "Kirill Strukov" <stkirik@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] act: init at 0.1.3
Date: Mon, 07 Oct 2019 11:45:22 +0000
Message-ID: <70615.patch.4381305e6ba4@nixpkgs.nixlore.dev>
In-Reply-To: <70615@nixpkgs.nixlore.dev>
References: <70615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70615/commits/4381305e6ba445462a9769bbb421237030f1d829
X-GitHub-Login: novoxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/act/default.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/admin/act/default.nix

diff --git a/pkgs/tools/admin/act/default.nix b/pkgs/tools/admin/act/default.nix
new file mode 100644
index 000000000000..8416f0609ece
--- /dev/null
+++ b/pkgs/tools/admin/act/default.nix
@@ -0,0 +1,26 @@
+{lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "act";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "nektos";
+    repo = "act";
+    rev = "v0.1.3";
+    sha256 = "1y1bvk93dzsxwjakmgpb5qyy3lqng7cdabi64b555c1z6b42mf58";
+  };
+
+  modSha256 = "0g7j9ysvsh7k8sg5nkxmkqnsa0xl824hynfg6cbmdydmb4lvv9rq";
+
+  subPackages = [ "." ];
+
+  buildFlags = [ "-tags netgo" "-tags release" ];
+
+  meta = with lib; {
+    description = "Run your GitHub Actions locally!";
+    homepage = "https://github.com/nektos/act";
+    license = licenses.mit;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67a338e5a793..0ee526f229c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -480,6 +480,8 @@ in
 
   abduco = callPackage ../tools/misc/abduco { };
 
+  act = callPackage ../tools/admin/act { };
+
   acct = callPackage ../tools/system/acct { };
 
   accuraterip-checksum = callPackage ../tools/audio/accuraterip-checksum { };
