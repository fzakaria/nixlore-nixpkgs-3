From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klayout: init at 0.26.2
Date: Sat, 11 Jan 2020 22:49:04 +0000
Message-ID: <73941.rc365546113@nixpkgs.nixlore.dev>
In-Reply-To: <73941.patch.2f0824d7823c@nixpkgs.nixlore.dev>
References: <73941@nixpkgs.nixlore.dev> <73941.patch.2f0824d7823c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73941#discussion_r365546113
X-GitHub-Login: jonringer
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

python is likely a nativeBuildInput..

can't think of a use case where you would need it as a build input unless you're linking against it
