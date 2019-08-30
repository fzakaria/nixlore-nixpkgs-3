From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS module for GNU Mailman Core
Date: Fri, 30 Aug 2019 15:16:30 +0000
Message-ID: <67708.rc319559057@nixpkgs.nixlore.dev>
In-Reply-To: <67708.rc319509014@nixpkgs.nixlore.dev>
References: <67708@nixpkgs.nixlore.dev> <67708.rc319509014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67708#discussion_r319559057
X-GitHub-Login: peti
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

I don't think that's cleaner at all. I don't want to pollute the global environment to set a variable that's relevant only for one, maybe two users on the system. This solution is much cleaner, IMHO.
