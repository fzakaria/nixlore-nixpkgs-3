From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC/RDY] make l2tp work with Strongswan
Date: Tue, 31 Oct 2017 02:36:48 +0000
Message-ID: <31019.rc147883476@nixpkgs.nixlore.dev>
In-Reply-To: <31019.patch.fe4f4de1c927@nixpkgs.nixlore.dev>
References: <31019@nixpkgs.nixlore.dev> <31019.patch.fe4f4de1c927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31019#discussion_r147883476
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -263,7 +263,12 @@ in {
>             { source = overrideNameserversScript;
>               target = "NetworkManager/dispatcher.d/02overridedns";
>             }
> -      ++ lib.imap1 (i: s: {
> +    ++ optional (cfg.basePackages ? networkmanager_l2tp)
> +    {
> +      target = "ipsec.d/stub";
> +      text = "";

here I just want to create the ipsec.d folder but didn't know how to do it without creating a stub file.
