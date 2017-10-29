From: "Casey Rodarmor" <casey@rodarmor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Python: remove $out/bin/__pycache__ in fixup phase
Date: Sun, 29 Oct 2017 01:41:45 +0000
Message-ID: <30915.patch.06bafbf57ab7@nixpkgs.nixlore.dev>
In-Reply-To: <30915@nixpkgs.nixlore.dev>
References: <30915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30915/commits/06bafbf57ab7e6a09b747d78d7b223c8cd52a32f
X-GitHub-Login: casey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/build-python-package-common.nix       | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/python/build-python-package-common.nix b/pkgs/development/interpreters/python/build-python-package-common.nix
index 2b383fe985d1..70e256f08722 100644
--- a/pkgs/development/interpreters/python/build-python-package-common.nix
+++ b/pkgs/development/interpreters/python/build-python-package-common.nix
@@ -29,4 +29,8 @@ attrs // {
 
     runHook postInstall
   '';
+
+  fixupPhase = attrs.fixupPhase or ''
+    rm -rf $out/bin/__pycache__
+  '';
 }
