From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Mon, 16 Nov 2020 17:22:48 +0000
Message-ID: <64319.rc524441453@nixpkgs.nixlore.dev>
In-Reply-To: <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r524441453
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +  # Produce a "standalone" version of Cling, suitable for running as an executable.
> +  # If set to false, the output will include extra files for using Cling as a library.
> +  standalone ? false
> +}:
> +
> +let
> +  # For using cling as a library (i.e. with xeus-cling)
> +  clingFull = clangStdenv.mkDerivation rec {

Do you really need clangStdenv here? It should correspond to the current version of `clang` which is clang 7. Is that okay?
