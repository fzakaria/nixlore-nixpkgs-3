From: "Ante Salinovic" <ante@oculo.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add AWS cli session manager plugin v1.1.54.0
Date: Tue, 04 Feb 2020 01:42:34 +0000
Message-ID: <79195.patch.4fab438989d8@nixpkgs.nixlore.dev>
In-Reply-To: <79195@nixpkgs.nixlore.dev>
References: <79195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79195/commits/4fab438989d878f78ac514909bfb2c3931e0406d
X-GitHub-Login: nikuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../admin/awscli-session-manager/default.nix  | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/tools/admin/awscli-session-manager/default.nix

diff --git a/pkgs/tools/admin/awscli-session-manager/default.nix b/pkgs/tools/admin/awscli-session-manager/default.nix
new file mode 100644
index 000000000000..7822a73b4aa3
--- /dev/null
+++ b/pkgs/tools/admin/awscli-session-manager/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchzip, unzip, python3 }:
+
+stdenv.mkDerivation rec {
+  pname = "awscli-session-manager";
+  version = "1.1.54.0";
+
+  phases = [ "unpackPhase" "installPhase" ];
+
+  base_url = "https://s3.amazonaws.com/session-manager-downloads/plugin";
+  docs_url = "https://docs.aws.amazon.com/systems-manager/${version}/userguide/";
+
+  src =
+    fetchzip rec {
+      name = "sessionmanager-bundle.zip";
+      url = "${base_url}/${version}/mac/${name}";
+      sha256 = "0q5wh8f0m282mdclnzppgh2f4zvswq89i52zpdi06qmi2byc33cf";
+    };
+
+  buildInputs = [ python3 ];
+
+  installPhase = ''
+    ./install -i $out -b $out/bin/${pname}
+    addToSearchPath _PATH $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "AWS Systems Manager Session Manager";
+    longDescription = ''
+      Session Manager is a fully managed AWS Systems Manager capability that
+      lets you manage your Amazon EC2 instances, on-premises instances,
+      and virtual machines (VMs).
+    '';
+    homepage = "${docs_url}/session-manager.html";
+    changelog = "${docs_url}/session-manager-working-with-install-plugin.html#plugin-version-history";
+    license = licenses.bsd3;
+    platforms = platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8bf22e01c74..e5c813787725 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -716,6 +716,8 @@ in
 
   awscli = callPackage ../tools/admin/awscli { };
 
+  awscli-session-manager = callPackage ../tools/admin/awscli-session-manager { };
+
   awsebcli = callPackage ../tools/virtualization/awsebcli {};
 
   awslogs = callPackage ../tools/admin/awslogs { };
