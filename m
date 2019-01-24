From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Thu, 24 Jan 2019 08:47:30 +0000
Message-ID: <47764.rc250509207@nixpkgs.nixlore.dev>
In-Reply-To: <47764.rc250449594@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.rc250449594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r250509207
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/extra-layouts.nix b/nixos/modules/services/x11/extra-layouts.nix
> @@ -0,0 +1,150 @@
> [...]
> +
> +  };
> +
> +  ###### implementation
> +
> +  config = mkIf (layouts != { }) {
> +
> +    nixpkgs.config.packageOverrides = super: {

I'm not familiar with overlays, i'll look into it.
