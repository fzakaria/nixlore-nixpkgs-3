From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: use nginxfmt and gixy
Date: Thu, 21 Mar 2019 15:01:14 +0000
Message-ID: <57979.rc267800533@nixpkgs.nixlore.dev>
In-Reply-To: <57979.rc267795420@nixpkgs.nixlore.dev>
References: <57979@nixpkgs.nixlore.dev> <57979.rc267795420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57979#discussion_r267800533
X-GitHub-Login: 4z3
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

I'm not sure how likely it is, but I'd argue that broken configurations should be fixed instead. Alternatively, `writeNginxConfig` can be overridden. This might not be the most convenient solution, but it's also not too painful either. Basically a `writeNginxConfig = self.writeText` would be sufficient. Anyway, if it's really desired, we can make it optional, or even pass arguments to `gixy` (but I haven't needed that myself before).
