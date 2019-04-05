From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evince: enable all backends
Date: Fri, 05 Apr 2019 12:36:22 +0000
Message-ID: <58277.rc272567602@nixpkgs.nixlore.dev>
In-Reply-To: <58277.patch.ad5cabf57524@nixpkgs.nixlore.dev>
References: <58277@nixpkgs.nixlore.dev> <58277.patch.ad5cabf57524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58277#discussion_r272567602
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -126,6 +126,7 @@ in {
>      services.dleyna-renderer.enable = mkDefault true;
>      services.dleyna-server.enable = mkDefault true;
>      services.gnome3.at-spi2-core.enable = true;
> +    services.gnome3.evince.enable = true;

Some people might want lighter sessions without Evince & gstreamer.

```suggestion
    services.gnome3.evince.enable = mkDefault true;
```
