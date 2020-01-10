From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: symlink apache configuration to /etc/httpd/httpd.conf for use in the apachectl command
Date: Fri, 10 Jan 2020 13:10:02 +0000
Message-ID: <77326.rc365225963@nixpkgs.nixlore.dev>
In-Reply-To: <77326.rc365186817@nixpkgs.nixlore.dev>
References: <77326@nixpkgs.nixlore.dev> <77326.rc365186817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77326#discussion_r365225963
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
> @@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
>    prePatch = ''
>      sed -i config.layout -e "s|installbuilddir:.*|installbuilddir: $dev/share/build|"
>      sed -i support/apachectl.in -e 's|@LYNX_PATH@|${lynx}/bin/lynx|'
> +    sed -i support/apachectl.in -e 's|$HTTPD -t|$HTTPD -t -f /etc/httpd/httpd.conf|'

Oh, right. That would be an infinite recursion. :-(

I didn't realize that the generated `httpd.conf` would need to know the path of the package, but now that I think about it, I see why it might.

OK then, looks like the impure global path is the easiest solution for the time being.
