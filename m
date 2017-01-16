From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Somewhat saner cross-compiling through bootstrapping
Date: Mon, 16 Jan 2017 05:30:40 +0000
Message-ID: <21915.rc96166608@nixpkgs.nixlore.dev>
In-Reply-To: <21915.rc96160260@nixpkgs.nixlore.dev>
References: <21915@nixpkgs.nixlore.dev> <21915.rc96160260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21915#discussion_r96166608
X-GitHub-Login: Ericson2314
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

Oh I already removed crossSystem (it's just used for picking stdenvs now). I was going to remove `stdenv.cross` after in a kind of victory lap :).
