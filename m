From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Sat, 29 Dec 2018 00:57:54 +0000
Message-ID: <51721.rc244435827@nixpkgs.nixlore.dev>
In-Reply-To: <51721.rc244059765@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev> <51721.rc244059765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#discussion_r244435827
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
> @@ -0,0 +1,80 @@
> [...]
> +    rapidjson gd shapelib libharu lmdb gmp mpfr postgresql hiredis expat
> +  ];
> +
> +  buildInputs = [ gawk ];
> +
> +  configurePhase = "";
> +  postPatch = ''
> +    cd lib

We need the normal autoreconf to run in the lib directory, buildPhase is too late.
