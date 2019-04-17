From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/light: add control options
Date: Wed, 17 Apr 2019 04:38:47 +0000
Message-ID: <59742.rc276076524@nixpkgs.nixlore.dev>
In-Reply-To: <59742.rc275968000@nixpkgs.nixlore.dev>
References: <59742@nixpkgs.nixlore.dev> <59742.rc275968000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59742#discussion_r276076524
X-GitHub-Login: ghost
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

@grahamc What's the purpose of light module then? Also there is an inconsistency for laptop users. We have `sound.mediaKeys` but have no brightness keys control.
