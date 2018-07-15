From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dwarf-fortress: Refactor, round 2: let the user pick which version of the lazy pack to install
Date: Sun, 15 Jul 2018 01:13:43 +0000
Message-ID: <43470.rc202528845@nixpkgs.nixlore.dev>
In-Reply-To: <43470.patch.fe847fcc929b@nixpkgs.nixlore.dev>
References: <43470@nixpkgs.nixlore.dev> <43470.patch.fe847fcc929b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43470#discussion_r202528845
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/wrapper/default.nix b/pkgs/games/dwarf-fortress/wrapper/default.nix
> @@ -101,5 +80,26 @@ stdenv.mkDerivation rec {
> [...]
> +  postBuild = ''
> +    # De-symlink init.txt
> +    cp $out/data/init/init.txt init.txt
> +    rm $out/data/init/init.txt
> +    mv init.txt $out/data/init/init.txt
> +  '' + lib.optionalString enableDFHack ''
> +    rm $out/hack/symbols.xml
> +    echo "[$out/hack/symbols.xml] $(cat ${dwarf-fortress}/hash.md5.orig) => $(cat ${dwarf-fortress}/hash.md5)"

Can't figure out why this is never echoing. It seems like this started happening fairly recently, too - dfhack used to work just fine!
