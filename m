From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Thu, 31 Dec 2020 17:12:14 +0000
Message-ID: <85827.rc550568584@nixpkgs.nixlore.dev>
In-Reply-To: <85827.rc550397741@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.rc550397741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r550568584
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
> @@ -0,0 +1,150 @@
> [...]
> +    patches = oilPatches;
> +
> +    buildInputs = [ readline cmark py-yajl makeWrapper ];
> +
> +    nativeBuildInputs = [ re2c file ];
> +
> +    # runtime deps
> +    propagatedBuildInputs = with python27.pkgs; [ python27 six typing ];

Yeah, not problem in maintaining the `disabled = !python27Packages.isPy27`, makes it clear that the package is never meant to be built with Python 3.
