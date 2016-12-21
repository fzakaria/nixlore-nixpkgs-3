From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: Roundup 14
Date: Wed, 21 Dec 2016 14:07:08 +0000
Message-ID: <21335.rc93442972@nixpkgs.nixlore.dev>
In-Reply-To: <21335.patch.4e6c7faf3680@nixpkgs.nixlore.dev>
References: <21335@nixpkgs.nixlore.dev> <21335.patch.4e6c7faf3680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21335#discussion_r93442972
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/4.5.nix b/pkgs/applications/virtualization/xen/4.5.nix
> @@ -52,25 +63,60 @@ let
> [...]
> -                 ];
> +      # Note this lacks patches for:
> +      # XSA-201
> +      # XSA-199
> +      # XSA-197
> +      # they didn't apply, and there are plenty of other patches here
> +      # to get this deployed as-is.
> +      xenPatches = [ ./0001-libxl-Spice-image-compression-setting-support-for-up.patch

@NeQuissimus I found surprises today :P I've been missing these for ages.
