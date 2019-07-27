From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Sat, 27 Jul 2019 10:56:21 +0000
Message-ID: <65283.rc307961863@nixpkgs.nixlore.dev>
In-Reply-To: <65283.patch.f0d23b63432d@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.patch.f0d23b63432d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r307961863
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/x2goserver.nix b/nixos/modules/programs/x2goserver.nix
> @@ -0,0 +1,54 @@
> [...]
> +  cfg = config.programs.x2goserver;
> +in {
> +  options.programs.x2goserver.enable = mkEnableOption "x2goserver";
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.x2goserver ];
> +    users.extraGroups.x2gouser = {};
> +    users.extraUsers.x2gouser = {

`users.users.x2go` please.
