From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/light: add control options
Date: Wed, 17 Apr 2019 13:46:17 +0000
Message-ID: <59742.rc276248959@nixpkgs.nixlore.dev>
In-Reply-To: <59742.rc275968000@nixpkgs.nixlore.dev>
References: <59742@nixpkgs.nixlore.dev> <59742.rc275968000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59742#discussion_r276248959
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

Right. The PR adding that also received the same feedback after it had been merged, and it wasn't removed to avoid breaking users who had already enabled it. The purpose is for setting up the udev rules and whatnot that the module already does.
