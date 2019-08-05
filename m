From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Mon, 05 Aug 2019 00:36:20 +0000
Message-ID: <65283.rc310411858@nixpkgs.nixlore.dev>
In-Reply-To: <65283.rc307962980@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.rc307962980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r310411858
X-GitHub-Login: infinisil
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

Even still you should `StateDirectory` instead. `createHome` is also kind of bad because you can't control the permissions of the home directory.
