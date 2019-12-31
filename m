From: "saggzz" <paul.bajorat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] Update python_gettingStarted.md
Date: Tue, 31 Dec 2019 13:06:15 +0000
Message-ID: <76734.patch.4f81c88213b5@nixpkgs.nixlore.dev>
In-Reply-To: <76734@nixpkgs.nixlore.dev>
References: <76734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76734/commits/4f81c88213b5c6595ba43957032ca87147dbe4cf
X-GitHub-Login: joriatyBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python_gettingStarted.md | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/python_gettingStarted.md b/doc/languages-frameworks/python_gettingStarted.md
index bcdf55dd328a..bd10fdaedba0 100644
--- a/doc/languages-frameworks/python_gettingStarted.md
+++ b/doc/languages-frameworks/python_gettingStarted.md
@@ -1,8 +1,10 @@
 1. Global installation of Python in `configuration.nix` in `environment.systemPackages` with e.g. `(python36.withPackages(ps: with ps; [ numpy ]))`
 2. Create a nix expression like `python.nix` with all dependencies for Python: 
+
 ```
 with import <nixpkgs> {};
 
 (python35.withPackages (ps: [ps.numpy ps.toolz])).env
-´´´
+```
+
 3. Set up temporary Python environment with nix-shell: `$ nix-shell python.nix`
