From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] add various elementary thirdparty applications
Date: Sat, 08 Sep 2018 16:18:34 +0000
Message-ID: <46365.rc216134388@nixpkgs.nixlore.dev>
In-Reply-To: <46365.patch.0f760506be44@nixpkgs.nixlore.dev>
References: <46365@nixpkgs.nixlore.dev> <46365.patch.0f760506be44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46365#discussion_r216134388
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quilter/default.nix b/pkgs/applications/editors/quilter/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  patches = [
> +    # Fixes build with vala 0.42
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/decathorpe/elementary-appcenter-rpms/master/sources/quilter/00-fix-vala-042-errors.patch";
> +      sha256 = "1wnq3div72bacxcvviqr2c6c8nhmlqrqz33j645sfmvyihik5qb7";
> +    })
> +    # I should upstream this

Yes, you really should. But you should pass `datadir` to the script instead of `prefix`.
