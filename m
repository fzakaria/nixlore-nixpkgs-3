From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spyder: withPackages passthru for python console (closes #70986)
Date: Mon, 11 Nov 2019 22:33:01 +0000
Message-ID: <71989.c552647341@nixpkgs.nixlore.dev>
In-Reply-To: <71989@nixpkgs.nixlore.dev>
References: <71989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71989#issuecomment-552647341
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `withPackages` shouldn't conflict as it is a python `passthru` (i.e., as in `python.withPackages ...`) and not a python packages `passthru`. That is, using `nix repl`
```
nix-repl>  :l <nixpkgs>
nix-repl> lib.attrNames python.passthru
[ "buildEnv" "executable" "implementation" "interpreter" "isPy2" "isPy27" "isPy3" "isPy33" "isPy34" "isPy35" "isPy36" "isPy37" "isPy3k" "isPyPy" "libPrefix" "pkgs" "pythonAtLeast" "pythonForBuild" "pythonOlder" "pythonVersion" "sitePackages" "sourceVersion" "ucsEncoding" "withPackages" ]
```
while
```
nix-repl> lib.attrNames pythonPackages.nltk.passthru
[ "pythonModule" "pythonPath" "requiredPythonModules" ]
```
