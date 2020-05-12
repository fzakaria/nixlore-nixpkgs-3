From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 0.16.0 -> 0.17.1
Date: Tue, 12 May 2020 20:11:09 +0000
Message-ID: <87638.c627567515@nixpkgs.nixlore.dev>
In-Reply-To: <87638@nixpkgs.nixlore.dev>
References: <87638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87638#issuecomment-627567515
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Maybe so. But I would like to avoid introducing regressions. 

do you mind applying this diff?
```
diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
index bd933205f6a..a1cc0f4431b 100644
--- a/pkgs/development/python-modules/awkward/default.nix
+++ b/pkgs/development/python-modules/awkward/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   };

   nativeBuildInputs = [ pytestrunner ];
-  checkInputs = [ pandas pyarrow pytest h5py ];
+  checkInputs = [ pandas pytest h5py ];
   propagatedBuildInputs = [ numpy ];

   checkPhase = ''
```
