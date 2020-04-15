From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: Fix build with python on macOS
Date: Wed, 15 Apr 2020 13:36:33 +0000
Message-ID: <85287.rc408846573@nixpkgs.nixlore.dev>
In-Reply-To: <85287.patch.6e92ea181853@nixpkgs.nixlore.dev>
References: <85287@nixpkgs.nixlore.dev> <85287.patch.6e92ea181853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85287#discussion_r408846573
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -33,7 +34,14 @@ stdenv.mkDerivation rec {
> [...]
> +    # https://lists.gnupg.org/pipermail/gnupg-devel/2020-April/034591.html
> +    (fetchpatch {
> +      name = "0001-Fix-python-tests-on-non-Linux.patch";
> +      url = "https://lists.gnupg.org/pipermail/gnupg-devel/attachments/20200415/f7be62d1/attachment.obj";
> +      sha256 = "00d4sxq63601lzdp2ha1i8fvybh7dzih4531jh8bx07fab3sw65g";
> +    })
> +    # Disable python tests on Darwin as they use gpg (see configureFlags below)
> +  ] ++ lib.optional stdenv.isDarwin ./disable-python-tests.patch;

This way it is easier to maintain and less likely to accidentally to break on updates.
