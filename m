From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nylas-mail: 2.0.32
Date: Tue, 27 Jun 2017 19:56:41 +0000
Message-ID: <25600.rc124378800@nixpkgs.nixlore.dev>
In-Reply-To: <25600.patch.407324faa9b1@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev> <25600.patch.407324faa9b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600#discussion_r124378800
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/nylas-mail/default.nix b/pkgs/applications/networking/mailreaders/nylas-mail/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +    xorg.libXtst
> +    xorg.libxkbfile
> +  ];
> +
> +  # Runtime dependencies
> +  buildInputs = [ makeWrapper gnome2.gnome_keyring ];
> +
> +  phases = [ "unpackPhase" ];

Please consider using `buildCommand` instead of `phases` & `unpackPhase`.
