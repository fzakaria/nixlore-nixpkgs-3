From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] habitat: 0.32.2 -> 0.62.0
Date: Tue, 25 Sep 2018 08:32:13 +0000
Message-ID: <46138.rc220102423@nixpkgs.nixlore.dev>
In-Reply-To: <46138.patch.17b6efc007ef@nixpkgs.nixlore.dev>
References: <46138@nixpkgs.nixlore.dev> <46138.patch.17b6efc007ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46138#discussion_r220102423
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/habitat/default.nix b/pkgs/applications/networking/cluster/habitat/default.nix
> @@ -5,36 +5,68 @@ with rustPlatform;
> [...]
> +    export RUST_LOG=warn
> +  '';
> +
>    checkPhase = ''
>      runHook preCheck
>      echo "Running cargo test"
> -    cargo test --package hab
> +    # cargo test --package hab

There should be a comment why this was disabled.
I also rather would use `doCheck=false`.
