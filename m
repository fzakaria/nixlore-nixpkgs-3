From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igprof: init at v5.9.16
Date: Sun, 02 Jun 2019 01:27:33 +0000
Message-ID: <62215.rc289623231@nixpkgs.nixlore.dev>
In-Reply-To: <62215.patch.d5e89b50b252@nixpkgs.nixlore.dev>
References: <62215@nixpkgs.nixlore.dev> <62215.patch.d5e89b50b252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62215#discussion_r289623231
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/igprof/default.nix b/pkgs/development/tools/misc/igprof/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    longDescription = ''
> +      IgProf is a simple nice tool for measuring and analysing application
> +      memory and performance characteristics. IgProf requires no changes to the
> +      application or the build process.
> +    '';
> +
> +    license = stdenv.lib.licenses.gpl2;
> +    maintainers = with maintainers; [ ktf ];

This doesn't evaluate since `maintainers` is an attribute set in `stdenv.lib`. A typical pattern to use `with maintainers` is to use `meta = with stdenv.lib` which makes all attributes from `stdenv.lib` available in the `meta` block.
