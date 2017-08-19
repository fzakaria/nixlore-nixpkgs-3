From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine seems not to build in parallel
Date: Sat, 19 Aug 2017 15:02:32 +0000
Message-ID: <28405.c323528374@nixpkgs.nixlore.dev>
In-Reply-To: <28405@nixpkgs.nixlore.dev>
References: <28405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28405#issuecomment-323528374
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not very obvious, but you just need to set the `build-cores` option to `0`:
```
nix-build --option build-cores 0 -A wine
```
