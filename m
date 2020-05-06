From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jshon: 20160111.2 -> 20170302 + musl build
Date: Wed, 06 May 2020 22:13:45 +0000
Message-ID: <87109.rc421123227@nixpkgs.nixlore.dev>
In-Reply-To: <87109.patch.3cd697065855@nixpkgs.nixlore.dev>
References: <87109@nixpkgs.nixlore.dev> <87109.patch.3cd697065855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87109#discussion_r421123227
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/jshon/default.nix b/pkgs/development/tools/parsing/jshon/default.nix
> @@ -1,29 +1,26 @@
> [...]
> -      sha256 = "04rss2nprl9nqblc7smq0477n54hm801xgnnmvyzni313i1n6vhl";
> -    })
> -  ];
> -
>    buildInputs = [ jansson ];
>  
> -  patchPhase =
> +  patches = lib.optional stdenv.hostPlatform.isMusl

Just unconditionally apply this. That way it is less likely to bitrot.
The patch should build cleanly with glibc.
