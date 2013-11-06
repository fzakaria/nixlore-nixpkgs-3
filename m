From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld on MacOS X 10.9 doesn't accept -E and -rpath options anymore
Date: Wed, 06 Nov 2013 09:43:30 +0000
Message-ID: <1157.c27856139@nixpkgs.nixlore.dev>
In-Reply-To: <1157@nixpkgs.nixlore.dev>
References: <1157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1157#issuecomment-27856139
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nougad, my patch adds the shell command 

```
export MACOSX_DEPLOYMENT_TARGET=10.5
```

to the GHC build, but apparently that isn't good enough. Could you please edit the patched file `pkgs/development/compilers/ghc/7.6.3.nix` so that it says

```
export MACOSX_DEPLOYMENT_TARGET=10.9
```

instead? Maybe that improves matters?
