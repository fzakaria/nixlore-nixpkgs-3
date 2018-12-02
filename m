From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pmount: add pmount programs module
Date: Sun, 02 Dec 2018 22:42:47 +0000
Message-ID: <51406.rc238118321@nixpkgs.nixlore.dev>
In-Reply-To: <51406.patch.d26007af8829@nixpkgs.nixlore.dev>
References: <51406@nixpkgs.nixlore.dev> <51406.patch.d26007af8829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51406#discussion_r238118321
X-GitHub-Login: jfrankenau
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

I presume pmount does not create `/media` on its own? Personally, I prefer using a tmpfiles rule or maybe even a tmpfs for this. But it may be better to leave it up to the user in the first place.
