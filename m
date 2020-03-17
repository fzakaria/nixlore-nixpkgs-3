From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Replace overridePythonAttrs with overrideArgs, add for Rust and Go as well
Date: Tue, 17 Mar 2020 17:17:05 +0000
Message-ID: <46842.c600194159@nixpkgs.nixlore.dev>
In-Reply-To: <46842@nixpkgs.nixlore.dev>
References: <46842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46842#issuecomment-600194159
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh would it be hard to actually define full builder hierarchy for this RFC? Of top of my head, there are:
```
* derivation { }
** stdenv.mkDerivation {}
*** runCommand* {} and other trivial builders (writeFile, writeScript, writeScriptBin)
**** buildEnv
***** python.withPackages {}
*** python.pkgs.buildPythonPackage {}
*** python.pkgs.buildPythonApplication {}
*** mkDerivation {} # <-- Qt (!) TODO rename
*** androidenv.buildApp {}
```
there are many more, but at least it would good to know that `python.withPackages` is a different branch than `buildPythonApplication`, and it can also be overriden.

Maybe this hierarchy can be crowdsourced as part of RFC
