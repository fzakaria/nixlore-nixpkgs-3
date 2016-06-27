From: "tdroxler" <tdroxler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-shell -p haskellPackages.git` fails
Date: Mon, 27 Jun 2016 08:46:00 +0000
Message-ID: <15935.c228687217@nixpkgs.nixlore.dev>
In-Reply-To: <15935@nixpkgs.nixlore.dev>
References: <15935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15935#issuecomment-228687217
X-GitHub-Login: tdroxler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of my colleague just found a workaround. So in my configuration I had:

```
 environment.systemPackages = with pkgs; with haskellPackages; [
     ...
     git
    ...
];
```

the problem is that it tries to install the git package from `pkgs` AND `haskellPackages`. So using `pgks.git` in the above list works, because this is the git package of haskell that is broken.
