From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: 3.0 -> 3.2
Date: Thu, 11 Oct 2018 19:33:24 +0000
Message-ID: <48180.rc224577304@nixpkgs.nixlore.dev>
In-Reply-To: <48180.rc224436953@nixpkgs.nixlore.dev>
References: <48180@nixpkgs.nixlore.dev> <48180.rc224436953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48180#discussion_r224577304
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

I agree, but I don't see a good way to do it either. I don't really like the whole business of putting `yaracpp` in its own file, but I don't see a way around it. I'm naively hoping for upstream help in the future.
