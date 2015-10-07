From: "Rommel M. Martinez" <ebzzry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sympy: enable ipython
Date: Wed, 07 Oct 2015 05:00:34 +0000
Message-ID: <10267.patch.fc20d1834e80@nixpkgs.nixlore.dev>
In-Reply-To: <10267@nixpkgs.nixlore.dev>
References: <10267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10267/commits/fc20d1834e80ca2fa2bcba4366044b5ccfcedf4d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f295e5d97887..ce769de4e3f1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13843,6 +13843,10 @@ let
 
     buildInputs = [ pkgs.glibcLocales ];
 
+    propagatedBuildInputs = with self; [
+      ipython
+    ];
+
     preCheck = ''
       export LANG="en_US.UTF-8"
     '';
