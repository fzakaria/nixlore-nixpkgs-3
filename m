From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Somewhat saner cross-compiling through bootstrapping
Date: Mon, 16 Jan 2017 03:29:08 +0000
Message-ID: <21915.rc96160260@nixpkgs.nixlore.dev>
In-Reply-To: <21915.r16735958@nixpkgs.nixlore.dev>
References: <21915@nixpkgs.nixlore.dev> <21915.r16735958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21915#discussion_r96160260
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -51,9 +79,23 @@ let
> [...]
> -    stdenv = stdenv // { inherit platform; };
> -    inherit buildPackages
> -      system platform crossSystem;
> +    inherit stdenv buildPackages
> +      buildPlatform hostPlatform targetPlatform;
> +  };
> +
> +  # The old identifiers for cross-compiling. These should eventually be removed,

Can you open an issue to track the eventual removal? Perhaps after the next release we can add a deprecation message with `builtins.trace`
