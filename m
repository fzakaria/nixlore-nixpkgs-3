From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: update mailman to version 3.2.2
Date: Thu, 29 Aug 2019 16:43:22 +0000
Message-ID: <67461.rc319168331@nixpkgs.nixlore.dev>
In-Reply-To: <67461.rc318257679@nixpkgs.nixlore.dev>
References: <67461@nixpkgs.nixlore.dev> <67461.rc318257679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67461#discussion_r319168331
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +  mailmanExe = with pkgs; stdenv.mkDerivation {
> +    name = "mailman-" + python37Packages.mailman.version;
> +    unpackPhase = ":";
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      sed >"$out/bin/mailman" <"${pythonEnv}/bin/mailman" \
> +        -e "2 iexport MAILMAN_CONFIG_FILE=/etc/mailman.cfg"

The patch is necessary, unfortunately. The script might be called by users, too, so it has to work in any environment -- not just the one defined for systemd.
