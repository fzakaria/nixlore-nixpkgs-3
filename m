From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS module for GNU Mailman Core
Date: Fri, 30 Aug 2019 13:21:29 +0000
Message-ID: <67708.rc319509014@nixpkgs.nixlore.dev>
In-Reply-To: <67708.patch.c1c1ce72213d@nixpkgs.nixlore.dev>
References: <67708@nixpkgs.nixlore.dev> <67708.patch.c1c1ce72213d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67708#discussion_r319509014
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +  mailmanExe = with pkgs; stdenv.mkDerivation {
> +    name = "mailman-" + python3Packages.mailman.version;
> +    unpackPhase = ":";
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      sed >"$out/bin/mailman" <"${pythonEnv}/bin/mailman" \
> +        -e "2 iexport MAILMAN_CONFIG_FILE=/etc/mailman.cfg"

If this needs to work for any user as you mentioned in https://github.com/NixOS/nixpkgs/pull/67461#discussion_r319168331, then I'd think `environment.sessionVariables` plus `systemd.services.mailman.environment` would be much cleaner
