From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dwarf-fortress: Refactor, round 2: let the user pick which version of the lazy pack to install
Date: Fri, 13 Jul 2018 09:53:02 +0000
Message-ID: <43470.rc202301501@nixpkgs.nixlore.dev>
In-Reply-To: <43470.patch.5f1013d87576@nixpkgs.nixlore.dev>
References: <43470@nixpkgs.nixlore.dev> <43470.patch.5f1013d87576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43470#discussion_r202301501
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/dwarf-therapist/wrapper.nix b/pkgs/games/dwarf-fortress/dwarf-therapist/wrapper.nix
> @@ -7,19 +7,27 @@ let
> [...]
> +  buildCommand = ''
> +    mkdir -p $out/bin
>  
> +    substitute $wrapper $out/bin/dwarftherapist \
> +      --subst-var-by stdenv_shell ${stdenv.shell} \
> +      --subst-var-by install $out \
> +      --subst-var-by therapist ${dwarf-therapist} \
> +      --subst-var-by qt_plugin_path "${pkgs.qt5.qtbase}/lib/qt-5.11/plugins/platforms"

We shouldn't be hardcoding the version, need to fix this.
