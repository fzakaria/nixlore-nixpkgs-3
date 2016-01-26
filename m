From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Add platforms
Date: Tue, 26 Jan 2016 14:48:54 +0000
Message-ID: <12588.c175055393@nixpkgs.nixlore.dev>
In-Reply-To: <12588@nixpkgs.nixlore.dev>
References: <12588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12588#issuecomment-175055393
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We build a combination binutils out of the gnu binutils and cctools, using
mostly the latter but a couple of tools from the former too.
On Tue, Jan 26, 2016 at 09:47 Eelco Dolstra notifications@github.com
wrote:

> Not sure if it was caused by this commit, but the nix:master jobset is
> now failing to evaluate:
> 
> in job ‘binaryTarball.x86_64-darwin’:
> Package ‘binutils-2.23.1’ in ‘/nix/store/xpz76m6rzfdsp260aias88w3jxql90gw-git-export/pkgs/development/tools/misc/binutils/default.nix:71’ is not supported on ‘x86_64-darwin’, refusing to evaluate.
> a) For `nixos-rebuild` you can set
>   { nixpkgs.config.allowBroken = true; }
> in configuration.nix to override this.
> 
> b) For `nix-env`, `nix-build` or any other Nix command you can add
>   { allowBroken = true; }
> to ~/.nixpkgs/config.nix.
> 
> Maybe #12606 https://github.com/NixOS/nixpkgs/pull/12606 works around
> this, but Darwin shouldn't depend on binutils in the first place, AFAIK.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/12588#issuecomment-175054800.
