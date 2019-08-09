From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [throttled] Enable custom config
Date: Fri, 09 Aug 2019 07:22:24 +0000
Message-ID: <65861.rc312356907@nixpkgs.nixlore.dev>
In-Reply-To: <65861.rc312316730@nixpkgs.nixlore.dev>
References: <65861@nixpkgs.nixlore.dev> <65861.rc312316730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65861#discussion_r312356907
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/throttled.nix b/nixos/modules/services/hardware/throttled.nix
> @@ -8,6 +8,12 @@ in {
>    options = {
>      services.throttled = {
>        enable = mkEnableOption "fix for Intel CPU throttling";
> +
> +      extraConfig = mkOption {
> +        type = types.str;
> +        default = "";

This could become quite long. I believe the repos docs are just fine for such an experimental project.
