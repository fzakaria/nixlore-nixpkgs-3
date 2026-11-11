From: "CosmicLatte914" <CosmitLatter914@git.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] git-remote-s3: init at 0.4.2
Date: Wed, 11 Nov 2026 22:20:48 +0000
Message-ID: <586938.patch.2a941d08efcf@nixpkgs.nixlore.dev>
In-Reply-To: <586938@nixpkgs.nixlore.dev>
References: <586938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586938/commits/2a941d08efcfc4398f8dd93a4d866e905c258cb8
X-GitHub-Login: CosmicLatte914
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111222048.7lah6yOLpAB1sOifuBByhiqKlzXdksyDyiBGNTUQbG8@z>

---
 pkgs/by-name/gi/git-remote-s3/package.nix | 34 +++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-remote-s3/package.nix

diff --git a/pkgs/by-name/gi/git-remote-s3/package.nix b/pkgs/by-name/gi/git-remote-s3/package.nix
new file mode 100644
index 000000000000..6c55a3aeff3c
--- /dev/null
+++ b/pkgs/by-name/gi/git-remote-s3/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "git-remote-s3";
+  version = "0.4.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "awslabs";
+    repo = "git-remote-s3";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5WsDPdqhyS6LCR6226qp2xZqUsdPO9yPO5n7h4s0Z0g=";
+  };
+
+  dependencies = [
+    python3Packages.boto3
+    python3Packages.botocore
+    python3Packages.urllib3
+  ];
+
+  build-system = [ python3Packages.poetry-core ];
+
+  meta = {
+    homepage = "https://github.com/awslabs/git-remote-s3";
+    description = "Git remote helper to use S3 as a git remote and LFS server";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ CosmicLatte914 ];
+    mainProgram = "git-remote-s3";
+  };
+})
