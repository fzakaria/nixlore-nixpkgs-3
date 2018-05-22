From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv, binutils: Build cctools targeting macOS on Linux without pointless rebuilds
Date: Tue, 22 May 2018 20:32:59 +0000
Message-ID: <40933.rc190043244@nixpkgs.nixlore.dev>
In-Reply-To: <40933@nixpkgs.nixlore.dev>
References: <40933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40933#discussion_r190043244
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/cctools/port.nix b/pkgs/os-specific/darwin/cctools/port.nix
> @@ -126,21 +118,12 @@ let
> [...]
> -          ${makeWrapper}/bin/makeWrapper "${maloader}/bin/ld-mac" "$out/bin/${targetPlatform.config}-$tool" \
> -            --add-flags "${xctoolchain}/bin/$tool"
> -          ln -s "$out/bin/${targetPlatform.config}-$tool" "$out/bin/$tool"
> -        done
> -      '';
> +    postInstall = ''
> +      cat >$out/bin/dsymutil << EOF
> +      #!${stdenv.shell}

Is this intended to be a noop?
