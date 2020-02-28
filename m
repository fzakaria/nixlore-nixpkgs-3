From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: Don't depend on gzip being in $PATH
Date: Fri, 28 Feb 2020 18:34:29 +0000
Message-ID: <81227.rc385855628@nixpkgs.nixlore.dev>
In-Reply-To: <81227.rc385734315@nixpkgs.nixlore.dev>
References: <81227@nixpkgs.nixlore.dev> <81227.rc385734315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81227#discussion_r385855628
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

I was trying to minimise dependencies, since gzip seems like the sort of thing that other low-level stuff would want to depend upon.  Bash is already in use here, and this can be done in pure bash, so I did it in pure bash.

At your suggestion [I tried it with wrapProgram here](https://github.com/chkno/nixpkgs/commit/0bb80f3e4ae781ceb587143ebab51a25d90d387e), and it didn't immediately blow up, so maybe that's fine?

I don't know which is more valuable here: minimal dependencies or the simpler build script.
