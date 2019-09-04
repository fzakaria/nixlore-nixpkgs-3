From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go 1.12 -> 1.13
Date: Wed, 04 Sep 2019 13:17:33 +0000
Message-ID: <68101.rc320752437@nixpkgs.nixlore.dev>
In-Reply-To: <68101.patch.afa22eff5757@nixpkgs.nixlore.dev>
References: <68101@nixpkgs.nixlore.dev> <68101.patch.afa22eff5757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68101#discussion_r320752437
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.13.nix b/pkgs/development/compilers/go/1.13.nix
> @@ -0,0 +1,234 @@
> [...]
> +    sed -i 's/TestLookup/testLookup/g' src/os/user/user_test.go
> +
> +    touch $TMPDIR/group $TMPDIR/hosts $TMPDIR/passwd
> +  '';
> +
> +  patches = [
> +    ./remove-tools-1.11.patch
> +    # ./ssl-cert-file-1.12.1.patch

SSL cert patch missing (https://github.com/rvolosatovs/nixpkgs/commit/ebf5d94eaaf2adb5c9794f1dc6fce65cf39cf4f3#diff-1f31e43c115a4b5fac34382fd3cbe504)
