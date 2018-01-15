From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn: add option to store credentials
Date: Mon, 15 Jan 2018 13:43:51 +0000
Message-ID: <33890.rc161521343@nixpkgs.nixlore.dev>
In-Reply-To: <33890.patch.22e83d266731@nixpkgs.nixlore.dev>
References: <33890@nixpkgs.nixlore.dev> <33890.patch.22e83d266731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33890#discussion_r161521343
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
> @@ -161,6 +166,27 @@ in
>              '';
>            };
>  
> +          authUserPass = mkOption {

There should be a warning, that using this option, will put user and password world-readable in nix store.
To avoid this a user would have to specify a file path for `auth-user-pass` in `services.openvpn.servers.<name>.config` instead.
For the latter one, we could also provide an option.
