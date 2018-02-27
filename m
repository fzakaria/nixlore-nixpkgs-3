From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Tue, 27 Feb 2018 00:11:45 +0000
Message-ID: <35557.rc170778616@nixpkgs.nixlore.dev>
In-Reply-To: <35557.rc170773720@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev> <35557.rc170773720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#discussion_r170778616
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
> @@ -1,80 +1,48 @@
> [...]
> -, transmission
> -, deluge
> -, config
> +{ lib, config, python
> +, delugeSupport ? true, deluge ? null
>  }:
>  
> +assert delugeSupport -> deluge != null;

No, it won't break. deluge should always be provided, unless someone explicitly does so but in that case he would have presumably disabled support. The assertion fails only when the package is called without deluge but delugeSupport is wanted. It's a common pattern used throughout nixpkgs to implement optional features.
