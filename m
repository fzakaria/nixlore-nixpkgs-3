From: "saggzz" <paul.bajorat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] Create python_gettingStarted.md
Date: Tue, 31 Dec 2019 13:06:14 +0000
Message-ID: <76734.patch.b6e647e08018@nixpkgs.nixlore.dev>
In-Reply-To: <76734@nixpkgs.nixlore.dev>
References: <76734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76734/commits/b6e647e0801876a86320d83425fffcba5c8be706
X-GitHub-Login: joriatyBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python_gettingStarted.md | 8 ++++++++
 1 file changed, 8 insertions(+)
 create mode 100644 doc/languages-frameworks/python_gettingStarted.md

diff --git a/doc/languages-frameworks/python_gettingStarted.md b/doc/languages-frameworks/python_gettingStarted.md
new file mode 100644
index 000000000000..bcdf55dd328a
--- /dev/null
+++ b/doc/languages-frameworks/python_gettingStarted.md
@@ -0,0 +1,8 @@
+1. Global installation of Python in `configuration.nix` in `environment.systemPackages` with e.g. `(python36.withPackages(ps: with ps; [ numpy ]))`
+2. Create a nix expression like `python.nix` with all dependencies for Python: 
+```
+with import <nixpkgs> {};
+
+(python35.withPackages (ps: [ps.numpy ps.toolz])).env
+´´´
+3. Set up temporary Python environment with nix-shell: `$ nix-shell python.nix`
