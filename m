From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Convert libs to a fixed-point
Date: Wed, 02 Aug 2017 02:23:33 +0000
Message-ID: <27797.c319549750@nixpkgs.nixlore.dev>
In-Reply-To: <27797@nixpkgs.nixlore.dev>
References: <27797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27797#issuecomment-319549750
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've used the following to verify the same attributes are being exported on lib:
```
[nix-shell:~/projects/nixpkgs]$ git checkout fixed-lib
Already on 'fixed-lib'

[nix-shell:~/projects/nixpkgs]$ echo "import ./lib" | nix-repl 2>&1 | tr ' ' $'\n' | sort | uniq > ../fixed-lib

[nix-shell:~/projects/nixpkgs]$ git checkout origin/master
Note: checking out 'origin/master'.
HEAD is now at 87b215d5f72... android-studio-preview: 3.0.0.7 -> 3.0.0.8

[nix-shell:~/projects/nixpkgs]$ echo "import ./lib" | nix-repl 2>&1 | tr ' ' $'\n' | sort | uniq > ../master

[nix-shell:~/projects/nixpkgs]$ diff ../fixed-lib ../master

[nix-shell:~/projects/nixpkgs]$ 
```
unfortunately this isn't recursive, looks like I have more testing to do:
```
10,11d9
<  defaultFunctor = «lambda»
<  defaultTypeMerge = «lambda»
16,17d13
<  isOptionType = «lambda»
<  isType = «lambda»
25d20
<  mkOptionType = «lambda»
31d25
<  setType = «lambda»
36d29
<  types = { ... }
```
on types.
