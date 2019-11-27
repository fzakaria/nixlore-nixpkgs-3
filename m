From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: add module
Date: Wed, 27 Nov 2019 21:17:00 +0000
Message-ID: <71052.rc351501020@nixpkgs.nixlore.dev>
In-Reply-To: <71052.rc346078979@nixpkgs.nixlore.dev>
References: <71052@nixpkgs.nixlore.dev> <71052.rc346078979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71052#discussion_r351501020
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/imwheel.nix b/nixos/modules/services/x11/imwheel.nix
> @@ -0,0 +1,69 @@
> [...]
> +  {
> +    options = {
> +      services.xserver.imwheel = {
> +        enable = mkEnableOption "IMWheel service";
> +
> +        options = mkOption {
> +          type = types.listOf types.str;
> +          default = ["--detach" "--buttons 45" "--kill"];

sorry for ping @Infinisil I don't want to be too pushy about this. I'm happy to implement any changes, just want to make sure you still feel we want to do them considering the comment above.
