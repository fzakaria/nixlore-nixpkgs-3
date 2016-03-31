From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: StrategoXT installation fails on Mac OS X 10.10.x
Date: Thu, 31 Mar 2016 17:20:01 +0000
Message-ID: <7018.c204032677@nixpkgs.nixlore.dev>
In-Reply-To: <7018@nixpkgs.nixlore.dev>
References: <7018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7018#issuecomment-204032677
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`strategoPackages.strategoxt` also depends on aterm which is currently marked as broken:

```
nix-build -A strategoPackages.strategoxt                                                      
error: Package ‘aterm-2.5-r21238’ in ‘/nix/store/6br6ivpg83y19lx9bh49jg5ryysgf8f6-nixpkgs-67bac56/pkgs/development/libraries/aterm/2.5.nix:29’ is marked as broken, refusing to evaluate.
```

This is using nixpkgs-16.03.
