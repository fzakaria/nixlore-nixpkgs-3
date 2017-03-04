From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager service: support changing the mac-address
Date: Sat, 04 Mar 2017 08:22:34 +0000
Message-ID: <23464.rc104283074@nixpkgs.nixlore.dev>
In-Reply-To: <23464.rc104255987@nixpkgs.nixlore.dev>
References: <23464@nixpkgs.nixlore.dev> <23464.rc104255987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23464#discussion_r104283074
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -140,6 +144,34 @@ in {
>          '';
>        };
>  
> +      ethernet.macAddress = mkOption {
> +        type = types.nullOr (types.either types.str (types.enum ["permanent" "preserve" "random" "stable"]));

I did this so that the networkmanager could choose the default value (if none has been set).

But after checking the blog-post, it might be better to use `"preserve"`

> Update-2017-01-25: with 1.6 release and newer, the default value changed from “permanent” to “preserve” [[commit](https://cgit.freedesktop.org/NetworkManager/NetworkManager/commit/?id=fae5ecec5a4d9987a1915441602cb78275a9f490)],[[bug](https://bugzilla.gnome.org/show_bug.cgi?id=770611)].

By setting the default to `"preserve"` might acctually fix the issue with setting `networking.interfaces.wlan0.macAddress` while the networkmanger is used.

I will change the default to `"preserve"`
