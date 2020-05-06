From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jshon: 20160111.2 -> 20170302 + musl build
Date: Wed, 06 May 2020 19:21:32 +0000
Message-ID: <87109.rc421034602@nixpkgs.nixlore.dev>
In-Reply-To: <87109.rc420916524@nixpkgs.nixlore.dev>
References: <87109@nixpkgs.nixlore.dev> <87109.rc420916524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87109#discussion_r421034602
X-GitHub-Login: B4dM4n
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

Done, added the upstream patch.
