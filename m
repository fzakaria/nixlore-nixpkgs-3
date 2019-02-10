From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_12: init at 1.12beta2
Date: Sun, 10 Feb 2019 09:26:24 +0000
Message-ID: <54950.rc255329564@nixpkgs.nixlore.dev>
In-Reply-To: <54950.rc252834542@nixpkgs.nixlore.dev>
References: <54950@nixpkgs.nixlore.dev> <54950.rc252834542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54950#discussion_r255329564
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.12.nix b/pkgs/development/compilers/go/1.12.nix
> @@ -0,0 +1,239 @@
> [...]
> +
> +    sed -i 's/unrecognized/unknown/' src/cmd/link/internal/ld/lib.go
> +
> +    touch $TMPDIR/group $TMPDIR/hosts $TMPDIR/passwd
> +  '';
> +
> +  patches = [
> +    ./gocache-move-1.12.patch

@orivej's suggestion seems to work fine, dropping the patch
