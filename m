From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublimeMerge: init at 1058
Date: Wed, 26 Sep 2018 01:36:14 +0000
Message-ID: <47378.rc220404259@nixpkgs.nixlore.dev>
In-Reply-To: <47378.patch.8b8cf2453796@nixpkgs.nixlore.dev>
References: <47378@nixpkgs.nixlore.dev> <47378.patch.8b8cf2453796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47378#discussion_r220404259
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sublime-merge/common.nix b/pkgs/development/tools/sublime-merge/common.nix
> @@ -0,0 +1,90 @@
> [...]
> +        patchelf \
> +          --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +          --set-rpath ${libPath}:${stdenv.cc.cc.lib}/lib${stdenv.lib.optionalString stdenv.is64bit "64"} \
> +          $i
> +      done
> +
> +      # Rewrite pkexec|gksudo argument. Note that we can't delete bytes in binary.
> +      sed -i -e 's,/bin/cp\x00,cp\x00\x00\x00\x00\x00\x00,g' sublime_merge

This does not seem to be necessary.
