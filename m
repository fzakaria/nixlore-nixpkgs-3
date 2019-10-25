From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-rs: 0.1.9 -> 0.2.0
Date: Fri, 25 Oct 2019 21:14:23 +0000
Message-ID: <71976.rc339241831@nixpkgs.nixlore.dev>
In-Reply-To: <71976.patch.23d04f64892e@nixpkgs.nixlore.dev>
References: <71976@nixpkgs.nixlore.dev> <71976.patch.23d04f64892e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71976#discussion_r339241831
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/powerline-rs/default.nix b/pkgs/tools/misc/powerline-rs/default.nix
> @@ -1,28 +1,25 @@
> [...]
> +    # commit for more details.
> +    rev = "e4fcd19659e7f5ff56ffc6a57a0fdbc0280dc5bd";
> +    # rev = version;
>  
> -  nativeBuildInputs = [ pkgconfig file perl cmake curl ];
> -  buildInputs = [ openssl libssh2 libgit2 libzip ] ++ lib.optional stdenv.isDarwin Security;
> +    sha256 = "0a1frfn8jpbbrk9xg305pgwzl3dnk6g95ar8fpsrk4sly2alhsj2";
> +  }) {};

you call your default.nix with only callPackage, lib and FetchFromGitLab. Yet, it expects a "pkgs"

Honestly, i would just use the normal rustPlatform.buildRustPackage workflow that you had before,
