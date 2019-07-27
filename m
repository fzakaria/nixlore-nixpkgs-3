From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Sat, 27 Jul 2019 11:49:30 +0000
Message-ID: <65283.rc307962980@nixpkgs.nixlore.dev>
In-Reply-To: <65283.patch.f0d23b63432d@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.patch.f0d23b63432d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r307962980
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/x2goserver.nix b/nixos/modules/programs/x2goserver.nix
> @@ -0,0 +1,54 @@
> [...]
> +in {
> +  options.programs.x2goserver.enable = mkEnableOption "x2goserver";
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.x2goserver ];
> +    users.extraGroups.x2gouser = {};
> +    users.extraUsers.x2gouser = {
> +      createHome = true;

See comment below about `systemd` service. This could be replaced by `StateDirectory = "x2go";` if the `systemd` service was used.
