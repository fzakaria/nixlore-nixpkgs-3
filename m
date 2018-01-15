From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn: add option to store credentials
Date: Mon, 15 Jan 2018 16:59:41 +0000
Message-ID: <33890.rc161573053@nixpkgs.nixlore.dev>
In-Reply-To: <33890.rc161521343@nixpkgs.nixlore.dev>
References: <33890@nixpkgs.nixlore.dev> <33890.rc161521343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33890#discussion_r161573053
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
> @@ -161,6 +166,27 @@ in
>              '';
>            };
>  
> +          authUserPass = mkOption {

Setting the credentials inside the NixOS configuration would really help in many situations, even with the compromise of a world-readable username/password. 

I'm not entirely sure though if we should provide an additional option to configure a custom credentials-file, as this is just a generic OpenVPN option. I guess it would make more sense when, at some point, the OpenVPN configuration can be done with the Nix language entirely. The only reason for this change is, that it is not possible to set the credentials from the NixOS configuration otherwise. What do you think?
