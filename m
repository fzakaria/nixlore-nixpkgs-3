From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dwarf-fortress: Refactor, round 2: let the user pick which version of the lazy pack to install
Date: Sun, 15 Jul 2018 07:36:42 +0000
Message-ID: <43470.rc202534037@nixpkgs.nixlore.dev>
In-Reply-To: <43470.rc202435351@nixpkgs.nixlore.dev>
References: <43470@nixpkgs.nixlore.dev> <43470.rc202435351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43470#discussion_r202534037
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/dwarf-therapist/wrapper.nix b/pkgs/games/dwarf-fortress/dwarf-therapist/wrapper.nix
> @@ -7,19 +7,27 @@ let
> [...]
>    passthru = { inherit dwarf-fortress dwarf-therapist; };
>  
> -  postBuild = ''
> -    # DwarfTherapist assumes it's run in $out/share/dwarftherapist and
> -    # therefore uses many relative paths.
> -    wrapProgram $out/bin/dwarftherapist \
> -      --run "cd $out/share/dwarftherapist"
> +  buildCommand = ''

I changed it to use `stdenv.mkDerivation`. Is there a reason why symlinkJoin was necessary for the wrapper? It seems to work fine using `stdenv.mkDerivation` and `preferLocalBuild` like the DF wrapper.
