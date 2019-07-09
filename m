From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakounePlugins.kak-ansi: init at 0.2.1
Date: Tue, 09 Jul 2019 21:11:36 +0000
Message-ID: <64310.rc301796008@nixpkgs.nixlore.dev>
In-Reply-To: <64310.rc301767566@nixpkgs.nixlore.dev>
References: <64310@nixpkgs.nixlore.dev> <64310.rc301767566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64310#discussion_r301796008
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins.nix b/pkgs/applications/editors/kakoune/plugins.nix
> @@ -1,5 +1,42 @@
> [...]
> +      rev = "v${version}";
> +      sha256 = "15bw3rhwmary50j850akm766ig6klflgkily60m5zvic0rsvlk2p";
> +    };
> +
> +    buildInputs = [ stdenv ];
> +
> +    buildPhase = ''
> +      $CC -O2 -std=c99 -o kak-ansi-filter kak-ansi-filter.c

No, I sort of got here in a weird way, where I'm using C as a sort of performant, guaranteed-on-POSIX scripting language and then built it ahead of time on Nix.  That's why, when installed outside of Nix, the plugin builds it when necessary at Kakoune boot.

Not quite happy about that, but not sure how to support being installed by the other Kakoune methods, which don't have a build step.
