From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cheesecutter: init at unstable-2019-12-06
Date: Sun, 15 Mar 2020 17:16:33 +0000
Message-ID: <82666.rc392693618@nixpkgs.nixlore.dev>
In-Reply-To: <82666.patch.baf747b2340d@nixpkgs.nixlore.dev>
References: <82666@nixpkgs.nixlore.dev> <82666.patch.baf747b2340d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82666#discussion_r392693618
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cheesecutter/default.nix b/pkgs/applications/audio/cheesecutter/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  installFlags = [ "DESTDIR=$(out)" ];
> +
> +  postInstall = ''
> +    cd $out
> +    mkdir -p {bin,share/cheesecutter}
> +    mv -t bin ccutter ct2util
> +    mv -t share/cheesecutter example_tunes

This works around the weird install target of the Makefile, which just dumps binaries & example files into $DESTDIR. I'll make that abit prettier in abit by just replacing the installPhase.
