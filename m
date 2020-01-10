From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: symlink apache configuration to /etc/httpd/httpd.conf for use in the apachectl command
Date: Fri, 10 Jan 2020 12:39:54 +0000
Message-ID: <77326.rc365215732@nixpkgs.nixlore.dev>
In-Reply-To: <77326.rc365186817@nixpkgs.nixlore.dev>
References: <77326@nixpkgs.nixlore.dev> <77326.rc365186817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77326#discussion_r365215732
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
> @@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
>    prePatch = ''
>      sed -i config.layout -e "s|installbuilddir:.*|installbuilddir: $dev/share/build|"
>      sed -i support/apachectl.in -e 's|@LYNX_PATH@|${lynx}/bin/lynx|'
> +    sed -i support/apachectl.in -e 's|$HTTPD -t|$HTTPD -t -f /etc/httpd/httpd.conf|'

@peti the generated `httpd.conf` references the package itself, so if the package is modified that means the path in the nix store to `httpd.conf` is modified. I'm not a functional programmer, but even given the lazy semantics of `nix` I don't think that works... :man_shrugging:
