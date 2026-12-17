From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verus: init at 0.2026.12.06.d8ac11a
Date: Thu, 17 Dec 2026 23:12:57 +0000
Message-ID: <595697.rc4970563866@nixpkgs.nixlore.dev>
In-Reply-To: <595697.rc4970256773@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev> <595697.rc4970256773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697#discussion_r4970563866
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217231257.HEe9CE0FgHlSeIblbrdf4MnChW1SRE4O2gc4rihE6Ws@z>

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

These are update scripts that maintainers and r-ryantm run to bump versions. They never run during a build. Shell update scripts are standard nixpkgs practice
