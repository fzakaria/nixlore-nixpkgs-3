From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Adding a derivation for the 1.8 Go compiler
Date: Sat, 25 Feb 2017 19:10:23 +0000
Message-ID: <23122.rc103085857@nixpkgs.nixlore.dev>
In-Reply-To: <23122.rc103085001@nixpkgs.nixlore.dev>
References: <23122@nixpkgs.nixlore.dev> <23122.rc103085001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23122#discussion_r103085857
X-GitHub-Login: ixmatus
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

No not all, I think one of them is the same but I wanted to "copy it" just to make sure it was distinct because the others needed tweaks.
