From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jshon: 20160111.2 -> 20170302 + musl build
Date: Wed, 06 May 2020 16:14:16 +0000
Message-ID: <87109.rc420916524@nixpkgs.nixlore.dev>
In-Reply-To: <87109.patch.3cd697065855@nixpkgs.nixlore.dev>
References: <87109@nixpkgs.nixlore.dev> <87109.patch.3cd697065855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87109#discussion_r420916524
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/jshon/default.nix b/pkgs/development/tools/parsing/jshon/default.nix
> @@ -1,31 +1,23 @@
> [...]
> -
>    buildInputs = [ jansson ];
>  
>    patchPhase =
>      ''
>        substituteInPlace Makefile --replace "/usr/" "/"
> +    '' + lib.optionalString stdenv.hostPlatform.isMusl ''
> +      substituteInPlace jshon.c --replace "uint" "unsigned int"

I made a PR for upstream:
```
fetchpatch {
  # https://github.com/keenerd/jshon/pull/62
  url = "https://github.com/keenerd/jshon/commit/96b4e9dbf578be7b31f29740b608aa7b34df3318.patch";
  sha256 = "<INSERT_REAL_CHECKSUM_HERE>";
}
```
