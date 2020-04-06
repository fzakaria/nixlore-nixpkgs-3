From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: make all plugins optional
Date: Mon, 06 Apr 2020 06:29:07 +0000
Message-ID: <84433.rc403855449@nixpkgs.nixlore.dev>
In-Reply-To: <84433.patch.095beda2839a@nixpkgs.nixlore.dev>
References: <84433@nixpkgs.nixlore.dev> <84433.patch.095beda2839a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84433#discussion_r403855449
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -325,16 +318,75 @@ in {
>          '';
>        };
>  
> +      enableFortiSSL = mkOption {

I think we might even just remove the VPN plug-ins from basePackages and let users install the VPN providers manually to `netowrk-manager.packages`. And using `passthru` to let users know what files to link to `environment.etc` and `tmpfiles.d` (I think there should be a way to make these unnecessary but we can leave that for the future.)
