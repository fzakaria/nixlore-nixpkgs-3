From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compilers/ghcjs/base.nix: Take ghcjsNodePkgs as argument
Date: Thu, 09 Feb 2017 15:23:32 +0000
Message-ID: <22574.c278673796@nixpkgs.nixlore.dev>
In-Reply-To: <22574@nixpkgs.nixlore.dev>
References: <22574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22574#issuecomment-278673796
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch hmm... you are right. After some more trying, it looks like I'm hitting some weird corner case with how Nix deals with paths. Maybe you can enlighten me about this?

I'm using `some-haskell-package-set.callPackage` on this `base.nix` file. However, depending on how I write the path to `base.nix`, the reference to the relative paths to the nodejs stuff above either works or not. 

Calling `callPackage` on these three alternatives work properly (i.e., the nodejs related paths are correctly resolved):

* `"${pkgs.path}/pkgs/development/compilers/ghcjs/base.nix"`

* `(pkgs.path + "/pkgs/development/compilers/ghcjs/base.nix")`

* `let ghcjsNixDir = "${pkgs.path}/pkgs/development/compilers/ghcjs"; in "${ghcjsNixDir}/base.nix"`
  
With this, however, resolution of the nodejs related paths fails:

* `let ghcjsNixDir = pkgs.path + "/pkgs/development/compilers/ghcjs"; in "${ghcjsNixDir}/base.nix"`.

What's going on?


In any case, leaving this path-resolution issue aside, the fact that this change allows overriding the nodejs packages used by GHCJS is a good enough feature to add. It makes working on GHCJS easier.
