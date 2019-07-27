From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Sat, 27 Jul 2019 23:47:15 +0000
Message-ID: <65283.rc307980753@nixpkgs.nixlore.dev>
In-Reply-To: <65283.rc307961834@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.rc307961834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r307980753
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/x2goserver.nix b/nixos/modules/programs/x2goserver.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +let
> +  cfg = config.programs.x2goserver;
> +in {
> +  options.programs.x2goserver.enable = mkEnableOption "x2goserver";
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.x2goserver ];

It isn't. Usually the enduser is probably not interested in `x2golistsessions` or similar, and absolute paths work, so I removed it.
