From: "afrepues" <afrepues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-gitignore: init at v3.0.0
Date: Thu, 06 Sep 2018 13:41:32 +0000
Message-ID: <46112.rc215629309@nixpkgs.nixlore.dev>
In-Reply-To: <46112.patch.6445cf588761@nixpkgs.nixlore.dev>
References: <46112@nixpkgs.nixlore.dev> <46112.patch.6445cf588761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46112#discussion_r215629309
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nix-gitignore/default.nix b/pkgs/build-support/nix-gitignore/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +# - zero or more directories. For example, "a/**/b" matches "a/b",
> +# - "a/x/b", "a/x/y/b" and so on.
> +
> +with builtins;
> +
> +let
> +  debug = a: trace a a;
> +  tail = l: elemAt l ((length l) - 1);

As there is a `tail` function in `builtins` already, I recommend that you use a different name to make the code easier to read.
