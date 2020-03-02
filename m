From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: Don't depend on gzip being in $PATH
Date: Mon, 02 Mar 2020 23:32:19 +0000
Message-ID: <81227.rc386714859@nixpkgs.nixlore.dev>
In-Reply-To: <81227.rc385734315@nixpkgs.nixlore.dev>
References: <81227@nixpkgs.nixlore.dev> <81227.rc385734315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81227#discussion_r386714859
X-GitHub-Login: lovesegfault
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

What dependencies does `wrapProgram` bring in? From what I can see it's just a shell?
