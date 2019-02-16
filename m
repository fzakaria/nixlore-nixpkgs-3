From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxtyping: init at 1.8.3
Date: Sat, 16 Feb 2019 04:18:53 +0000
Message-ID: <55490.rc257445688@nixpkgs.nixlore.dev>
In-Reply-To: <55490.patch.773bd62dc916@nixpkgs.nixlore.dev>
References: <55490@nixpkgs.nixlore.dev> <55490.patch.773bd62dc916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55490#discussion_r257445688
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/t4kcommon/default.nix b/pkgs/games/t4kcommon/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "t4kcommon";
> +    rev = "upstream/${version}";
> +    sha256 = "13q02xpmps9qg8zrzzy2gzv4a6afgi28lxk4z242j780v0gphchp";
> +  };
> +
> +  patches = [
> +    # patch from debian to support libpng16 instead of libpng12
> +    (fetchpatch {

`fetchurl` is sufficient since this is a static file.
