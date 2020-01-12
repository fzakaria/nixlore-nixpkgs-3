From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klayout: init at 0.26.2
Date: Sun, 12 Jan 2020 08:30:53 +0000
Message-ID: <73941.rc365565997@nixpkgs.nixlore.dev>
In-Reply-To: <73941.rc365546113@nixpkgs.nixlore.dev>
References: <73941@nixpkgs.nixlore.dev> <73941.rc365546113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73941#discussion_r365565997
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/klayout/default.nix b/pkgs/applications/misc/klayout/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [
> +    which
> +  ];
> +
> +  buildInputs = [
> +    python

Klayout actually embeds both a ruby and a python interpreter, so we need to link against libpython.
