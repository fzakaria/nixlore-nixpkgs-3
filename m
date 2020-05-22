From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/documentation: add option to generate caches
Date: Fri, 22 May 2020 08:13:35 +0000
Message-ID: <86489.rc429106431@nixpkgs.nixlore.dev>
In-Reply-To: <86489.patch.edc6a76cc025@nixpkgs.nixlore.dev>
References: <86489@nixpkgs.nixlore.dev> <86489.patch.edc6a76cc025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86489#discussion_r429106431
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -187,7 +197,30 @@ in
>        environment.systemPackages = [ pkgs.man-db ];
>        environment.pathsToLink = [ "/share/man" ];
>        environment.extraOutputsToInstall = [ "man" ] ++ optional cfg.dev.enable "devman";
> -      environment.etc."man.conf".source = "${pkgs.man-db}/etc/man_db.conf";
> +      environment.etc."man_db.conf".text =
> +        let
> +          manualPages = pkgs.symlinkJoin {

Maybe `buildEnv` would be more suitable, since it allows linking only `/share/man` of each package and requires fewer symlinks, e.g.

```
buildEnv {
  name = "man-paths";
  paths = config.environment.systemPackages;
  pathsToLink = ["/share/man"];
  extraOutputsToInstall = ["man"];
  ignoreCollisions = true;
}
```
