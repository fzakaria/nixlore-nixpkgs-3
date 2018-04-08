From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add `stubby` DNS-over-TLS service module
Date: Sun, 08 Apr 2018 21:46:07 +0000
Message-ID: <38586.rc179962444@nixpkgs.nixlore.dev>
In-Reply-To: <38586.rc179947401@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev> <38586.rc179947401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586#discussion_r179962444
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
> @@ -0,0 +1,195 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.stubby ];
> +
> +     users.extraUsers.stubby = {
> +       description = "stubby daemon user";
> +       isSystemUser = true;
> +       group = "root";

This service could also use systemd's `DynamicUser`, but using `stubby` as a group would be also a good start.
