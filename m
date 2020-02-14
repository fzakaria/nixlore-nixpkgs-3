From: "Marcus Boyd" <mwb@geosol.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] clean jedi/default.nix
Date: Fri, 14 Feb 2020 03:17:22 +0000
Message-ID: <80084.patch.0d9eaa8b3f14@nixpkgs.nixlore.dev>
In-Reply-To: <80084@nixpkgs.nixlore.dev>
References: <80084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80084/commits/0d9eaa8b3f147815e6fd8ba7f71ca8a6ff4619ed
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jedi/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
index 9acea20223e7..0636ee1544cd 100644
--- a/pkgs/development/python-modules/jedi/default.nix
+++ b/pkgs/development/python-modules/jedi/default.nix
@@ -9,10 +9,6 @@ buildPythonPackage rec {
     sha256 = "01zqasl690x1i6dq4mvh13pz0cw8i276xsivsrnn00x90iqm42g9";
   };
 
-  # postPatch = ''
-  #   substituteInPlace requirements.txt --replace "parso==0.1.0" "parso"
-  # '';
-
   checkInputs = [ pytest glibcLocales tox pytestcov ];
 
   propagatedBuildInputs = [ parso ];
