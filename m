From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] verus: init at 0.2026.12.06.d8ac11a
Date: Thu, 17 Dec 2026 22:41:35 +0000
Message-ID: <595697.rc4970256773@nixpkgs.nixlore.dev>
In-Reply-To: <595697.patch.34d1feb70f95@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev> <595697.patch.34d1feb70f95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697#discussion_r4970256773
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217224135.g9Ej7Rfo0eLMs3jJd1oU6RoDJ3atdBesCrFlB7mryL4@z>

> diff --git a/pkgs/by-name/cv/cvc5/update-cadical.sh b/pkgs/by-name/cv/cvc5/update-cadical.sh
> @@ -0,0 +1,16 @@
> [...]
> +cadical=$(grep 'set(CaDiCaL_VERSION "rel-' "$src/cmake/FindCaDiCaL.cmake" | cut -d '"' -f 2 | cut -d - -f 2)
> +
> +if ! nix-instantiate --eval --argstr version "$cadical" \
> +  -E '{ version }: with import ./. { }; (cadical.override { inherit version; }).src.outputHash' >/dev/null; then
> +  echo "cvc5 needs cadical $cadical, which nixpkgs does not have" >&2
> +  exit 1
> +fi
> +sed -i "/cadical.override/s/[0-9][0-9.]*/$cadical/" "$package"

Could you please, please avoid using the shell to build Nix packages? Nix can handle that just fine without a shell.
