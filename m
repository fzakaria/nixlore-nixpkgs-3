From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: 3.0 -> 3.2
Date: Thu, 11 Oct 2018 13:06:46 +0000
Message-ID: <48180.rc224439816@nixpkgs.nixlore.dev>
In-Reply-To: <48180.rc224436953@nixpkgs.nixlore.dev>
References: <48180@nixpkgs.nixlore.dev> <48180.rc224436953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48180#discussion_r224439816
X-GitHub-Login: dtzWill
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

It seems strange to compare strings in different quoting styles (single quotes around `yara.rev`)? Kinda surprised it works, but since it seems to... :).
