From: "saggzz" <paul.bajorat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] Update python_gettingStarted.md
Date: Tue, 31 Dec 2019 13:06:24 +0000
Message-ID: <76734.patch.45f03af48350@nixpkgs.nixlore.dev>
In-Reply-To: <76734@nixpkgs.nixlore.dev>
References: <76734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76734/commits/45f03af483507750b8428ae74b91890f031739e4
X-GitHub-Login: joriatyBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python_gettingStarted.md                    | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/doc/languages-frameworks/python_gettingStarted.md b/doc/languages-frameworks/python_gettingStarted.md
index bc4a6c5985c8..9e5cdccedd1c 100644
--- a/doc/languages-frameworks/python_gettingStarted.md
+++ b/doc/languages-frameworks/python_gettingStarted.md
@@ -10,8 +10,11 @@ with import <nixpkgs> {};
 ```
 
 3. Set up temporary Python environment with nix-shell: `$ nix-shell python.nix`
-4. Run/execute any python script in `nix-shell`: `$ nix-shell python.nix --run "python3 mypyscript.py" `
-5. Use imperative pip in a virtualenv like in other OS: 
+4. Run/execute any python script in nix-shell: `$ nix-shell python.nix --run "python3 mypyscript.py" `
+
+Or try this as an alternative concept: 
+
+1. imperative pip in a virtualenv like in other OS: 
 ```
 with import <nixpkgs> {};
 with python36Packages;
@@ -52,8 +55,8 @@ stdenv.mkDerivation {
   '';
 }
 ```
-6. run it `$ nix-shell how_u_called_it.nix`
-7. In `requirements.txt` list whatever python modules e.g. matplotlib, pandas
-8. Therefore you could look for packages e.g. numpy `$ nix-env -qa '.*numpy.*'`
-9. Exit `$ nix-shell` like Ctrl+D or type `$ exit`.
-10. Now u should be ready to have an easy imperativ venv
+2. run it `$ nix-shell "how_u_called_it.nix"`
+3. In a`requirements.txt` file list whatever python modules e.g. matplotlib, pandas
+4. Therefore you could look for packages e.g. numpy `$ nix-env -qa '.*numpy.*'`
+5. Exit `$ nix-shell` like Ctrl+D or type `$ exit`.
+6. Now u should be ready to have an easy imperativ venv with pip
