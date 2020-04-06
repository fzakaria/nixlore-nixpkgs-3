From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: make all plugins optional
Date: Mon, 06 Apr 2020 06:31:54 +0000
Message-ID: <84433.rc403856421@nixpkgs.nixlore.dev>
In-Reply-To: <84433.rc403855449@nixpkgs.nixlore.dev>
References: <84433@nixpkgs.nixlore.dev> <84433.rc403855449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84433#discussion_r403856421
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -325,16 +318,75 @@ in {
>          '';
>        };
>  
> +      enableFortiSSL = mkOption {

In the current state this PR already removes all VPN plugins from the (now-gone) `basePackages`. they get added and configured conditionally on their respective options.

I think this is superior, even if more repetitive on our end, then making the user fiddle with `passthru`.
