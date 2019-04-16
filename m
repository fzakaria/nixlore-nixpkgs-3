From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/light: add control options
Date: Tue, 16 Apr 2019 20:00:12 +0000
Message-ID: <59742.rc275968000@nixpkgs.nixlore.dev>
In-Reply-To: <59742.patch.7682ecb8b4d0@nixpkgs.nixlore.dev>
References: <59742@nixpkgs.nixlore.dev> <59742.patch.7682ecb8b4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59742#discussion_r275968000
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/light.nix b/nixos/modules/programs/light.nix
> @@ -17,11 +18,82 @@ in
> [...]
>    config = mkIf cfg.enable {
>      environment.systemPackages = [ pkgs.light ];
>      services.udev.packages = [ pkgs.light ];
> +
> +    services.actkbd = mkIf cfg.mediaKeys.enable {
> +      enable = true;
> +      bindings = [
> +        { keys = [ 224 ]; events = [ "key" "rep" ]; command = "${light} -U ${toString cfg.mediaKeys.step}"; }

I'm not sure we actually want to include these sorts of options in NixOS as they increase evaluation time for each user, and are not very complicated. I would prefer we add documentation to the wiki on how to do this.
