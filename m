From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] networkmanager: enrich dispatcher PATH
Date: Mon, 21 May 2018 09:40:12 +0000
Message-ID: <39142.rc189541526@nixpkgs.nixlore.dev>
In-Reply-To: <39142.patch.f0980c40c135@nixpkgs.nixlore.dev>
References: <39142@nixpkgs.nixlore.dev> <39142.patch.f0980c40c135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39142#discussion_r189541526
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -229,20 +229,36 @@ in {
> [...]
>  
>              type = mkOption {
>                type = types.enum (attrNames dispatcherTypesSubdirMap);
>                default = "basic";
>                description = ''
> -                Dispatcher hook type. Only basic hooks are currently available.
> +                Dispatcher hook type. Look up the hooks described at
> +                https://developer.gnome.org/NetworkManager/stable/NetworkManager.html

One more, please. Change this to `<xlink>`, otherwise it isn't rendered as link
```
<link xlink:href="https://developer.gnome.org/NetworkManager/stable/NetworkManager.html">https://developer.gnome.org/NetworkManager/stable/NetworkManager.html</link>
```
