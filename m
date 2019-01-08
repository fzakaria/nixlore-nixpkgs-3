From: "Assassinkin" <iuns@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ec2_hibernate_linux_agent: init at 1.0.0
Date: Tue, 08 Jan 2019 13:35:56 +0000
Message-ID: <53651.patch.b69dc23b88e6@nixpkgs.nixlore.dev>
In-Reply-To: <53651@nixpkgs.nixlore.dev>
References: <53651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53651/commits/b69dc23b88e678e6a09a5c97c2d1d1c9efb0dd74
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/ec2_hibernate_agent/default.nix     | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/os-specific/linux/ec2_hibernate_agent/default.nix

diff --git a/pkgs/os-specific/linux/ec2_hibernate_agent/default.nix b/pkgs/os-specific/linux/ec2_hibernate_agent/default.nix
new file mode 100644
index 000000000000..d4421840f607
--- /dev/null
+++ b/pkgs/os-specific/linux/ec2_hibernate_agent/default.nix
@@ -0,0 +1,30 @@
+{ lib, python3, python3Packages, fetchFromGitHub, coreutils }:
+
+with python3.pkgs;
+
+buildPythonApplication rec {
+  pname = "ec2-hibernate-linux-agent";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = pname;
+    rev = "149cb45404c0f75f5fa634fbca7289132ff423e0";
+    sha256 = "1wivhn8y2f61q297hrckbn4fj8r56agv4l7qjk5xd6szbx11z1in";
+  };
+
+  prePatch = ''
+    substituteInPlace test/hibagent_test.py \
+      --replace /usr/bin/touch ${coreutils}/bin/touch
+  '';
+
+  checkInputs = with python3Packages; [ pytest ];
+
+  meta = with lib; {
+    description = "A Hibernating Agent for Linux on Amazon EC2 ";
+    homepage = https://github.com/aws/ec2-hibernate-linux-agent;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ psyanticy ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d5f77585eb3..e1baf42649fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -714,6 +714,8 @@ in
   dkimpy = with pythonPackages; toPythonApplication dkimpy;
 
   dpt-rp1-py = callPackage ../tools/misc/dpt-rp1-py { };
+ 
+  ec2_hibernate_linux_agent = callPackage ../os-specific/linux/ec2_hibernate_agent { };
 
   ecdsautils = callPackage ../tools/security/ecdsautils { };
 
