From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Don't depend `curl-config` when cross-compiling.
Date: Thu, 16 May 2019 02:18:29 +0000
Message-ID: <61552.rc284517334@nixpkgs.nixlore.dev>
In-Reply-To: <61552.rc284445048@nixpkgs.nixlore.dev>
References: <61552@nixpkgs.nixlore.dev> <61552.rc284445048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61552#discussion_r284517334
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -76,6 +77,9 @@ stdenv.mkDerivation {
>    configureFlags = stdenv.lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
>      "ac_cv_fread_reads_directories=yes"
>      "ac_cv_snprintf_returns_bogus=no"
> +    # Provide curl manually, do not rely on `curl-config`
> +    # See also `CURL_LDFLAGS` below.
> +    "--with-curl=${symlinkJoin { name = "curl-libs-and-headers"; paths = [ curl.out curl.dev ]; }}"

It breaks the closure size reductions from multiple outputs. When you link to that lib directory, you will also get the headers in closures.
