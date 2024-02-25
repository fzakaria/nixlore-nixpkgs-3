From: "acuteaura" <acuteaura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: use nginxfmt and gixy
Date: Sun, 25 Feb 2024 09:51:26 +0000
Message-ID: <57979.rc1501784670@nixpkgs.nixlore.dev>
In-Reply-To: <57979.rc267795420@nixpkgs.nixlore.dev>
References: <57979@nixpkgs.nixlore.dev> <57979.rc267795420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57979#discussion_r1501784670
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
> @@ -178,6 +178,16 @@ rec {
> [...]
> +  writeNginxConfig = name: text: pkgs.runCommand name {
> +    inherit text;
> +    passAsFile = [ "text" ];
> +  } /* sh */ ''
> +    cp "$textPath" $out
> +    ${pkgs.nginx-config-formatter}/bin/nginxfmt $out
> +    ${pkgs.gnused}/bin/sed -i '/^$/d' $out
> +    ${pkgs.gixy}/bin/gixy $out

here to complain about it, breaks generic forward proxy configs
