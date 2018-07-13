From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dwarf-fortress: Refactor, round 2: let the user pick which version of the lazy pack to install
Date: Fri, 13 Jul 2018 18:24:26 +0000
Message-ID: <43470.rc202435351@nixpkgs.nixlore.dev>
In-Reply-To: <43470.patch.5f1013d87576@nixpkgs.nixlore.dev>
References: <43470@nixpkgs.nixlore.dev> <43470.patch.5f1013d87576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43470#discussion_r202435351
X-GitHub-Login: matthewbauer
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

This looks wrong. buildCommand will override symlinkJoin behavior. Is there a reason to use this instead of postBuild?
