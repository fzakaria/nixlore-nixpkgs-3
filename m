From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] universum 1.6.0 is no longer broken
Date: Mon, 14 Oct 2019 12:30:41 +0000
Message-ID: <71094.rc334457590@nixpkgs.nixlore.dev>
In-Reply-To: <71094.patch.881979216d20@nixpkgs.nixlore.dev>
References: <71094@nixpkgs.nixlore.dev> <71094.patch.881979216d20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71094#discussion_r334457590
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1254,4 +1254,7 @@ self: super: {
>    # https://github.com/bitnomial/prometheus/issues/34
>    prometheus = doJailbreak super.prometheus;
>  
> +  # Version 1.6.0 is no longer broken

```suggestion
  # The doctests in universum-1.5.0 are broken.  The doctests in versions of universum after
  # 1.5.0 should be fixed, so this should be able to be removed.
```

I fleshed out this comment a little bit to make it a little easier for the package maintainers to know when this line can be removed.
