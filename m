From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: Don't depend on gzip being in $PATH
Date: Tue, 03 Mar 2020 21:05:50 +0000
Message-ID: <81227.rc387293134@nixpkgs.nixlore.dev>
In-Reply-To: <81227.rc385734315@nixpkgs.nixlore.dev>
References: <81227@nixpkgs.nixlore.dev> <81227.rc385734315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81227#discussion_r387293134
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
> @@ -17,6 +17,27 @@ stdenv.mkDerivation rec {
> [...]
> +          one_line
> +          echo "PATH=\"$out/bin:\$PATH\""
> +          remaining_lines
> +        } < "$f" > "$f.new"
> +        mv "$f.new" "$f"
> +        chmod +x "$f"
> +      fi
> +    done

```
$ nix-store -q --references "$(nix-instantiate --expr 'with import <nixpkgs> {}; makeWrapper')"
/nix/store/0s9...-make-wrapper.sh
/nix/store/9kr...-default-builder.sh
/nix/store/hla...-bash-4.4-p23.drv
/nix/store/jxg...-stdenv-linux.drv
/nix/store/l64...-hook.drv
```
But then `stdenv-linux` depends upon gzip:
```
$ nix-store -q --requisites "$(nix-instantiate --expr 'with import <nixpkgs> {}; makeWrapper')" | grep gzip
/nix/store/310...-gzip-1.10.tar.xz.drv
/nix/store/lqm...-gzip-1.10.drv
```
