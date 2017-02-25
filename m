From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Adding a derivation for the 1.8 Go compiler
Date: Sat, 25 Feb 2017 18:39:07 +0000
Message-ID: <23122.rc103085001@nixpkgs.nixlore.dev>
In-Reply-To: <23122.patch.d753ba4b22f5@nixpkgs.nixlore.dev>
References: <23122@nixpkgs.nixlore.dev> <23122.patch.d753ba4b22f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23122#discussion_r103085001
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.8.nix b/pkgs/development/compilers/go/1.8.nix
> @@ -0,0 +1,168 @@
> [...]
> +
> +    touch $TMPDIR/group $TMPDIR/hosts $TMPDIR/passwd
> +
> +    sed -i '1 a\exit 0' misc/cgo/errors/test.bash
> +  '';
> +
> +  patches =
> +    [ ./remove-tools-1.8.patch

Are these patches all different from the 1.7 versions?
