From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell development nix-shell on mac os fails complaining about /nixpkgs/pkgs/os-specific/linux/systemd/default.nix:10:1
Date: Fri, 07 Oct 2016 17:19:03 +0000
Message-ID: <19294.c252310165@nixpkgs.nixlore.dev>
In-Reply-To: <19294@nixpkgs.nixlore.dev>
References: <19294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19294#issuecomment-252310165
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem comes up because the `hakyll` package definition depends on `utillinux` for its tests:

```
"hakyll" = callPackage ({ ..., utillinux, ...}):
...
  testToolDepends = [ utillinux ];
...
```

I think I can fix it—I'll give it a try anyhow.
