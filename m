From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ili2c: init at 5.0.0
Date: Sat, 13 Jul 2019 23:41:35 +0000
Message-ID: <56893.rc303222499@nixpkgs.nixlore.dev>
In-Reply-To: <56893.patch.c8c751aca277@nixpkgs.nixlore.dev>
References: <56893@nixpkgs.nixlore.dev> <56893.patch.c8c751aca277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56893#discussion_r303222499
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ili2c/default.nix b/pkgs/tools/misc/ili2c/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  name = "ili2c-${version}";
> +  version = "4.7.11";
> +
> +  buildInputs = [ ant jdk makeWrapper ];
> +
> +  src = fetchFromGitHub {
> +    owner = "claeis";
> +    repo = "ili2c";

`repo = pname;` is a pretty common thing to do.
