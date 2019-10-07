From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] criterion: init at version 2.3.3
Date: Mon, 07 Oct 2019 13:05:57 +0000
Message-ID: <70609.rc332006317@nixpkgs.nixlore.dev>
In-Reply-To: <70609.patch.d166cdd0a163@nixpkgs.nixlore.dev>
References: <70609@nixpkgs.nixlore.dev> <70609.patch.d166cdd0a163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70609#discussion_r332006317
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchgit
> +    { url = "git://github.com/Snaipe/Criterion";
> +      rev = "v${version}";
> +      fetchSubmodules = true;
> +      sha256 = "0y1ay8is54k3y82vagdy0jsa3nfkczpvnqfcjm5n9iarayaxaq8p";
> +    };
> +
> +  buildInputs =

`cmake` and `pkg-config` should be in `nativeBuildInputs` instead of `buildInputs`.
