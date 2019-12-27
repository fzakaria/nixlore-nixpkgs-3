From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Babel: Fix use of glibcLocales, skip musl tests
Date: Fri, 27 Dec 2019 01:38:02 +0000
Message-ID: <75676.c569163012@nixpkgs.nixlore.dev>
In-Reply-To: <75676@nixpkgs.nixlore.dev>
References: <75676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75676#issuecomment-569163012
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect the unicode error difference occurs depending on the version of `nix`!

With nix 2.0.4 on NixOS 18.03 in the nixpkgs checkout of this PR, I can reproduce:

```
UnicodeEncodeError: 'ascii' codec can't encode character u'\xe0' in position 84: ordinal not in range(128)
```

But if I build with nix 2.3.1 by running, on the same machine:

```
NIX_PATH=nixpkgs=. nix-shell -p pkgs.nix --pure --run 'NIX_PATH=nixpkgs=. nix-build -A python27Packages.Babel'
```

then the build of the same `.drv` magically succeeds (bot nix versions produce the same `.drv`).

@edolstra Are you aware of any changes to `nix` that might induce this?
