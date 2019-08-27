From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: update mailman to version 3.2.2
Date: Tue, 27 Aug 2019 19:30:28 +0000
Message-ID: <67461.rc318257679@nixpkgs.nixlore.dev>
In-Reply-To: <67461.patch.17442edb4683@nixpkgs.nixlore.dev>
References: <67461@nixpkgs.nixlore.dev> <67461.patch.17442edb4683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67461#discussion_r318257679
X-GitHub-Login: infinisil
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

Can't this be done by just setting the env var in the systemd service?
