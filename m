From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Wed, 18 Oct 2017 12:34:14 +0000
Message-ID: <30429.rc145399653@nixpkgs.nixlore.dev>
In-Reply-To: <30429.rc145396019@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev> <30429.rc145396019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#discussion_r145399653
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/alot/default.nix b/pkgs/applications/networking/mailreaders/alot/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    postInstall = ''
> +      mkdir -p $out/share/applications $out/man
> +      cp -r docs/build/man $out/man
> +      cp -r extra/themes $out/share
> +
> +      sed "s,/usr/bin,$out/bin,g" extra/alot.desktop > $out/share/applications/alot.desktop
> +      wrapProgram $out/bin/alot \
> +        --prefix LD_LIBRARY_PATH : '${pkgs.lib.makeLibraryPath [ pkgs.notmuch pkgs.file pkgs.gpgme ]}'

why ? this is a part I haven't touched so I would rather not change it as it works
