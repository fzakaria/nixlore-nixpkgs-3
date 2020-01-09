From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buildbot: fix eval, and some twin issues
Date: Thu, 09 Jan 2020 01:08:11 +0000
Message-ID: <77324.rc364518874@nixpkgs.nixlore.dev>
In-Reply-To: <77324.patch.79de730e77c9@nixpkgs.nixlore.dev>
References: <77324@nixpkgs.nixlore.dev> <77324.patch.79de730e77c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77324#discussion_r364518874
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildbot/master.nix b/nixos/modules/services/continuous-integration/buildbot/master.nix
> @@ -222,7 +222,7 @@ in {
>    };
>  
>    config = mkIf cfg.enable {
> -    users.groups = optional (cfg.group == "buildbot") {
> +    users.groups = optionalAttrs (cfg.group == "buildbot") {

wouldn't it be better to always use `mkIf` for subtrees in the module system?
