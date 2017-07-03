From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Add site.tmac to fix man page coloring
Date: Mon, 03 Jul 2017 06:50:27 +0000
Message-ID: <27061.rc125219211@nixpkgs.nixlore.dev>
In-Reply-To: <27061.rc125191496@nixpkgs.nixlore.dev>
References: <27061@nixpkgs.nixlore.dev> <27061.rc125191496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27061#discussion_r125219211
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/groff/default.nix b/pkgs/tools/text/groff/default.nix
> @@ -59,6 +59,9 @@ stdenv.mkDerivation rec {
>    postInstall = ''
>      rm $doc/share/doc/groff/examples/hdtbl/*color*ps
>      find $doc/share/doc/groff/ -type f -print0 | xargs -0 sed -i -e 's/%%CreationDate: .*//'
> +    for f in 'man.local' 'mdoc.local'; do
> +        cat '${./site.tmac}' >>"$out/share/groff/site-tmac/$f"

'${./site.tmac}' expands to `'/nix/store/<hash>-site.tmac'` before the build script is executed.
