From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kdeconnect: Added programs.kdeconnect option
Date: Sun, 21 Mar 2021 13:30:32 +0000
Message-ID: <63899.rc598280416@nixpkgs.nixlore.dev>
In-Reply-To: <63899.rc598245312@nixpkgs.nixlore.dev>
References: <63899@nixpkgs.nixlore.dev> <63899.rc598245312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63899#discussion_r598280416
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kdeconnect.nix b/nixos/modules/programs/kdeconnect.nix
> @@ -0,0 +1,29 @@
> [...]
> +      kdeconnect.Note that it will open the TCP and UDP port from
> +      1714 to 1764 as they are needed for its correct working
> +    '';
> +    package = mkOption {
> +      default = pkgs.kdeconnect;
> +      defaultText = "pkgs.kdeconnect";
> +      type = types.package;
> +      description = ''

> An idea:
> 
> ```nix
>   kdeConnectImpl =
>     if config.services.xserver.desktopManager.gnome3.enable then
>       pkgs.gnomeExtensions.gsconnect
>     else if config.services.xserver.desktopManager.plasma5.enable then
>       pkgs.kdeconnect
>     else
>       throw "Don't know which KDE Connect implementation to use for this desktop";
> ```

I like this idea roughly, I think kdeconnect should be the default though.
