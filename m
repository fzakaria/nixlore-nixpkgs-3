From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dwarf-fortress: Refactor, round 2: let the user pick which version of the lazy pack to install
Date: Sat, 14 Jul 2018 22:59:37 +0000
Message-ID: <43470.rc202527195@nixpkgs.nixlore.dev>
In-Reply-To: <43470.rc202435351@nixpkgs.nixlore.dev>
References: <43470@nixpkgs.nixlore.dev> <43470.rc202435351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43470#discussion_r202527195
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

Specifically, here's the log when we use `postBuild` rebased against latest master. The symlink alias (dwarftherapist/DwarfTherapist) now fails.

I should also note that I'm trying to use it in a container.

```
building '/nix/store/5r6wa7f8hlymgbf2ms90c9ljmsxy5dph-dwarf-therapist-40.1.1.drv'...
chmod: changing permissions of '/nix/store/q8pqivs0xh34vgil8hmh2xkzpwk18k0c-dwarf-therapist-40.1.1/bin/dwarftherapist': Operation not permitted
builder for '/nix/store/5r6wa7f8hlymgbf2ms90c9ljmsxy5dph-dwarf-therapist-40.1.1.drv' failed with exit code 1
cannot build derivation '/nix/store/w1ld9xwxchf7zwydi9zd1wzf7b88pv7k-dwarf-fortress-full.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/id7vygj7inr00zlwzzvynbj8z182nsa2-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5g52k9mq297c8allssnknxhmrzn4ma8f-nixos-system-df-18.03.132750.91b286c8935.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bj4kbigg0x3cfy7kxy59axkn6ssgl3v4-etc-df.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r315hpn7122l851h15715vlvhak5lf4p-unit-container-df.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pqkkn9h8qbaawqbla0yg5wadx0r67rpp-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v88s4vvcggplz3d6ik50v3z5qhbm3xsx-nixos-system-battlespire-18.03.132750.91b286c8935.drv': 1 dependencies couldn't be built
error: build of '/nix/store/v88s4vvcggplz3d6ik50v3z5qhbm3xsx-nixos-system-battlespire-18.03.132750.91b286c8935.drv' failed
```
