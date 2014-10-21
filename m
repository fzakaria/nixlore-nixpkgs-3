From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Tue, 21 Oct 2014 21:28:57 +0000
Message-ID: <2689.c60001978@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-60001978
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti woo, thank you!

The diagnosis makes some sense, too. Locally my logs reported this this:

```
$ bzgrep -h "Using haddock" /nix/var/log/nix/**/*.bz2 | uniq
Using haddock version 2.14.3 found on system at:
```

So don't think 0.14.0 was involved at all for me.
