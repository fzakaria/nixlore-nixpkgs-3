From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kdeconnect: Added programs.kdeconnect option
Date: Sun, 15 Sep 2019 15:01:24 +0000
Message-ID: <63899.rc324467292@nixpkgs.nixlore.dev>
In-Reply-To: <63899.patch.42af3b3ab733@nixpkgs.nixlore.dev>
References: <63899@nixpkgs.nixlore.dev> <63899.patch.42af3b3ab733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63899#discussion_r324467292
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kdeconnect.nix b/nixos/modules/programs/kdeconnect.nix
> @@ -0,0 +1,24 @@
> +{ config, pkgs,lib, ... }:
> +with lib;
> +{
> +  options.programs.kdeconnect = {
> +    enable = mkEnableOption "kdeconnect";
> +    package = mkOption {
> +      default = pkgs.kdeconnect;

Please add `defaultText = "pkgs.kdeconnect";` after the `default = ...` line. That prevents the nixos manual from depending on pkgs.kdeconnect.
