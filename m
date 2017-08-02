From: "Rob Vermaas" <rob.vermaas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] Disable pyopenssl tests temporarily, due to hardcoded certificate that depend on a date before June 10-11 2017. Newest version of pyopenssl still has the same certificates as far as I could see.
Date: Wed, 02 Aug 2017 09:18:13 +0000
Message-ID: <27870.patch.5cff2032dc62@nixpkgs.nixlore.dev>
In-Reply-To: <27870@nixpkgs.nixlore.dev>
References: <27870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27870/commits/5cff2032dc622639e401dd6b4f046ee9d31c6c1d
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dce1e42e558f..1ef7beadee8c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21471,6 +21471,10 @@ in {
       sed -i 's/test_set_default_verify_paths/noop/' tests/test_ssl.py
     '';
 
+    # 20170626: Disable tests until the hardcoded certificates in the
+    # test sources are updated. This stopped working around June 10-11 2017.
+    doCheck = false;
+
     checkPhase = ''
       runHook preCheck
       export LANG="en_US.UTF-8";
