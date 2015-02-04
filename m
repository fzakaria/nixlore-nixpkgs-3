From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs: add examples of overriding attrsets and functions
Date: Wed, 04 Feb 2015 13:07:58 +0000
Message-ID: <5725.c72851235@nixpkgs.nixlore.dev>
In-Reply-To: <5725@nixpkgs.nixlore.dev>
References: <5725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5725#issuecomment-72851235
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Answering myself here. No need for the extra `attrs //` because the overrideDerivation does it already.

So, simplifying to:

``` nix
  nixpkgs.config = {
    packageOverrides = pkgs: {
      gitAndTools = pkgs.gitAndTools // {
        git-remote-hg = pkgs.lib.overrideDerivation pkgs.gitAndTools.git-remote-hg (attrs: {
          src = pkgs.fetchgit {
            url = "https://github.com/fingolfin/git-remote-hg.git";
            sha256 = "7c61c8f2be47d96c4244f0f8a3c8f9b994994b15dbe1754581f746888d705463";
          };
        });
      };
    };
  };
```

Thanks again for nix!
Composition all the way!

Cheers,
