From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] create_ap: init at 0.4.6
Date: Wed, 23 Jan 2019 21:15:38 +0000
Message-ID: <54000.rc250374874@nixpkgs.nixlore.dev>
In-Reply-To: <54000.patch.3f8973139471@nixpkgs.nixlore.dev>
References: <54000@nixpkgs.nixlore.dev> <54000.patch.3f8973139471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54000#discussion_r250374874
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/create_ap/default.nix b/pkgs/tools/networking/create_ap/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +, useHaveged ? false
> +
> +# nmcli is not required for create_ap.
> +# (defaulting to true because it is very likely already present)
> +, useNetworkManager ? true
> +
> +# You only need this if 'iw' can not recognize your adapter
> +, useWirelessTools ? false }:

How big is the closure size difference if all these options are set to true instead of just network managers? Because if this difference isn't big, might as well set them to true. `nix path-info -S` to query closure size.
