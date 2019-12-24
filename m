From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knock: init at 0.7.8
Date: Tue, 24 Dec 2019 23:36:25 +0000
Message-ID: <74793.rc361232433@nixpkgs.nixlore.dev>
In-Reply-To: <74793.patch.51a483525028@nixpkgs.nixlore.dev>
References: <74793@nixpkgs.nixlore.dev> <74793.patch.51a483525028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74793#discussion_r361232433
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/knockd.nix b/nixos/modules/services/security/knockd.nix
> @@ -0,0 +1,142 @@
> [...]
> +      type = with types; listOf package;
> +      description = "Extra packages to add to PATH.";
> +    };
> +
> +    options = mkOption {
> +      type = types.submodule {
> +        options = {
> +          useSyslog = mkEnableOption "logging messages through syslog()";

Unless there is a good reason this should be configurable I think this can be dropped. The standard on NixOS is to log through journald. Similarly `logfile` can be dropped.
