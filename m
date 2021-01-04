From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Mon, 04 Jan 2021 01:54:20 +0000
Message-ID: <85827.rc551086355@nixpkgs.nixlore.dev>
In-Reply-To: <85827.rc551079089@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.rc551079089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r551086355
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
> @@ -0,0 +1,124 @@
> [...]
> +    buildInputs = [ readline cmark py-yajl makeWrapper ];
> +
> +    nativeBuildInputs = [ re2c file ];
> +
> +    propagatedBuildInputs = with python27Packages; [ six typing ];
> +
> +    doCheck = true;
> +    dontStrip = true;

It doesn't look like it. Good catch; dropped in local copy.
