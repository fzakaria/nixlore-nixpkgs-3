From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] charles: init at 4.2.6
Date: Sat, 14 Jul 2018 04:23:48 +0000
Message-ID: <43502.rc202505452@nixpkgs.nixlore.dev>
In-Reply-To: <43502.patch.d21216076254@nixpkgs.nixlore.dev>
References: <43502@nixpkgs.nixlore.dev> <43502.patch.d21216076254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43502#discussion_r202505452
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +        $out/share/icons/hicolor/$dim/apps/charles.png
> +      for mimetype in application-har+json.png application-vnd.tcpdump.pcap.png application-x-charles-savedsession.png application-x-charles-trace.png; do
> +        install -D -m644 icon/$dim/mimetypes/$mimetype \
> +          $out/share/icons/hicolor/$dim/mimetypes/$mimetype
> +      done
> +    done
> +
> +    install -D -m644 doc/licenses/bounce-license.txt \

Are licenses really required in the output?
