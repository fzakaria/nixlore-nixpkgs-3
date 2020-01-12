From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-netlib: remove insecure openssl dependency and unnecessary asio
Date: Sun, 12 Jan 2020 17:03:14 +0000
Message-ID: <77568.rc365596946@nixpkgs.nixlore.dev>
In-Reply-To: <77568.patch.3a22c758094f@nixpkgs.nixlore.dev>
References: <77568@nixpkgs.nixlore.dev> <77568.patch.3a22c758094f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77568#discussion_r365596946
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cpp-netlib/default.nix b/pkgs/development/libraries/cpp-netlib/default.nix
> @@ -14,18 +14,22 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  # The test driver binary lacks an RPath to the library's libs
> +  preCheck = ''
> +    export LD_LIBRARY_PATH=$PWD/libs/network/src
> +  '';
> +
> +  # Most tests make network GET requests to various websites
> +  doCheck = false;

All of this is a no-op change from the status quo, since `doCheck = false` is the default. However, I spent some time getting the test driver to at least execute and pass some tests (with above `preCheck` hook), and felt like it was worth documenting.  A handful of tests pass, but a significant enough majority try to do something like `GET https://github.com` that I felt like it wasn't worth going through and patching them all out.
