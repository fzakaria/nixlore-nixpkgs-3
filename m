From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Better documentation for python.buildEnv / virtualenv
Date: Tue, 10 Feb 2015 23:07:35 +0000
Message-ID: <5623.c73803998@nixpkgs.nixlore.dev>
In-Reply-To: <5623@nixpkgs.nixlore.dev>
References: <5623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5623#issuecomment-73803998
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look at using nix-shell using the clang example in the wiki: https://nixos.org/wiki/Howto_develop_software_on_nixos#Example_1:_Using_nix-shell_to_Initialize_a_Development_Shell

```
$ mkdir myenv
$ TMPDIR=`pwd`/myenv nix-shell default.nix -A clangEnv --out-link gcroot
```

I can exit the nix-shell, and then `source myenv/env-vars` which gives me clang in my PATH again, so that kind of works. Also, after adding a shellHook to the expression, I can run that manually with $shellHook.

I was expecting "--out-link gcroot" to create a symlink called "gcroot" pointing to somewhere in /nix/var/nix/gcroots/, but no symlink was created, and I couldn't find anything in /nix/var/nix/gcroots/ that looked related.

Keeping copies of nixpkgs around, as @iElectric suggested, is a reasonable option.

Just to be clear, I don't personally have a use for myEnvFun any more, so I don't mind if it gets removed, and I'd be happy to remove the parts of the wiki that refer to it. Perhaps nix-rehash or NixUP is the way to go for a persistent development environment outside of NixOS.
