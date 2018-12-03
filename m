From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pmount: add pmount programs module
Date: Mon, 03 Dec 2018 17:44:59 +0000
Message-ID: <51406.rc238369534@nixpkgs.nixlore.dev>
In-Reply-To: <51406.rc238118321@nixpkgs.nixlore.dev>
References: <51406@nixpkgs.nixlore.dev> <51406.rc238118321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51406#discussion_r238369534
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/pmount.nix b/nixos/modules/programs/pmount.nix
> @@ -0,0 +1,16 @@
> [...]
> +  config = lib.mkIf config.programs.pmount.enable {
> +
> +    security.wrappers = {
> +      pmount.source = "${pkgs.pmount.out}/bin/pmount";
> +      pumount.source = "${pkgs.pmount.out}/bin/pumount";
> +    };
> +
> +    system.activationScripts.pmount = "mkdir -p /media";

Yes, it's probably too restrictive and needs more flexibilty..
