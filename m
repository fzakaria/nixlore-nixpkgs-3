From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Tue, 20 Mar 2018 16:29:55 +0000
Message-ID: <30429.rc175834692@nixpkgs.nixlore.dev>
In-Reply-To: <30429.rc175280136@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev> <30429.rc175280136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#discussion_r175834692
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/alot/default.nix b/pkgs/applications/networking/mailreaders/alot/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/share/applications $out/man
> +    cp -r docs/build/man $out/man
> +    cp -r extra/themes $out/share
> +
> +    sed "s,/usr/bin,$out/bin,g" extra/alot.desktop > $out/share/applications/alot.desktop
> +    wrapProgram $out/bin/alot \
> +      --prefix LD_LIBRARY_PATH : '${lib.makeLibraryPath [ notmuch file gpgme ]}'

leftover from the current derivation code. it seems to work fine without it so I removed it
