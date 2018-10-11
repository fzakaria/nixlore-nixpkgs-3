From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: 3.0 -> 3.2
Date: Thu, 11 Oct 2018 19:35:08 +0000
Message-ID: <48180.rc224577771@nixpkgs.nixlore.dev>
In-Reply-To: <48180.rc224436953@nixpkgs.nixlore.dev>
References: <48180@nixpkgs.nixlore.dev> <48180.rc224436953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48180#discussion_r224577771
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/retdec/yaracpp.nix b/pkgs/development/tools/analysis/retdec/yaracpp.nix
> @@ -0,0 +1,49 @@
> [...]
> +  postPatch = ''
> +      # check if our version of yara is the same version that upstream expects
> +      echo "Checking version of yara"
> +      expected_rev="$( sed -n -e 's|.*URL https://github.com/.*/archive/\(.*\)\.zip.*|\1|p' "deps/CMakeLists.txt" )"
> +      if [ "$expected_rev" != '${yara.rev}' ]; then
> +        echo "The yara dependency has the wrong version: ${yara.rev} while $expected_rev is expected."
> +        exit 1
> +      fi

The quoting is because the `$expected_rev` is a bash variable (expanded within double quotes) while `${yara.rev}` is a nix variable which is expanded before bash gets to see the script. So from bash's point of view it is a string literal, which generally should be in single quotes to avoid accidental expansion of variables. Technically using `shellEscape` would be even better, but in this case its just a hash and shouldn't matter either way.
