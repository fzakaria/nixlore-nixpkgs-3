From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: use nginxfmt and gixy
Date: Thu, 21 Mar 2019 14:51:31 +0000
Message-ID: <57979.rc267795420@nixpkgs.nixlore.dev>
In-Reply-To: <57979.patch.7437268cd496@nixpkgs.nixlore.dev>
References: <57979@nixpkgs.nixlore.dev> <57979.patch.7437268cd496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57979#discussion_r267795420
X-GitHub-Login: Mic92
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

How likely is gixy to break valid configuration?
