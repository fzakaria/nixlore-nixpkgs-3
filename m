From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-build-uncached: init at 0.1.1
Date: Fri, 15 May 2020 16:25:04 +0000
Message-ID: <87575.rc425912353@nixpkgs.nixlore.dev>
In-Reply-To: <87575.patch.021662cf1357@nixpkgs.nixlore.dev>
References: <87575@nixpkgs.nixlore.dev> <87575.patch.021662cf1357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87575#discussion_r425912353
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/nix-build-uncached/default.nix b/pkgs/development/tools/misc/nix-build-uncached/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, buildGoPackage, fetchFromGitHub, nix, makeWrapper }:
> +
> +buildGoPackage rec {

```suggestion
buildGoModule rec {
```

and then set `vendorSha256 = null;`
