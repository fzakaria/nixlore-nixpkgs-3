From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Tue, 14 Aug 2018 21:08:58 +0000
Message-ID: <45013.rc210104413@nixpkgs.nixlore.dev>
In-Reply-To: <45013.rc210096284@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev> <45013.rc210096284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#discussion_r210104413
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fflas-ffpack/default.nix b/pkgs/development/libraries/fflas-ffpack/default.nix
> @@ -6,20 +6,29 @@ stdenv.mkDerivation rec {
> [...]
> -  ] ++ stdenv.lib.optionals doCheck checkInputs;
> +  ] ++ stdenv.lib.optionals doInstallCheck checkInputs;
> +
>    buildInputs = [ givaro openblas];
> +
> +  # doInstallCheck needed for darwin
> +  doInstallCheck = true;
> +  installCheckTarget = "check";

No this was my mistake, I saw a segfault and assumed it was the same problem, but it was actually openblas. But then it wasn't running the tests so it was looking like it was working.
