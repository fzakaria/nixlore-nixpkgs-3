From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakounePlugins.kak-ansi: init at 0.2.1
Date: Fri, 06 Sep 2019 19:29:12 +0000
Message-ID: <64310.rc321879187@nixpkgs.nixlore.dev>
In-Reply-To: <64310.patch.eb824c144e81@nixpkgs.nixlore.dev>
References: <64310@nixpkgs.nixlore.dev> <64310.patch.eb824c144e81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64310#discussion_r321879187
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/kak-ansi.nix b/pkgs/applications/editors/kakoune/plugins/kak-ansi.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "eraserhd";
> +    repo = "kak-ansi";
> +    rev = "v${version}";
> +    sha256 = "15bw3rhwmary50j850akm766ig6klflgkily60m5zvic0rsvlk2p";
> +  };
> +  buildPhase = ''
> +    $CC -O2 -std=c99 -o kak-ansi-filter kak-ansi-filter.c

Still sceptical of this. Suppose guix wants to also have kak-ansi. They have to copy this? Why not just let people who want to precompile run make?
