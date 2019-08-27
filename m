From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Don't depend `curl-config` when cross-compiling.
Date: Tue, 27 Aug 2019 09:45:11 +0000
Message-ID: <61552.rc317989414@nixpkgs.nixlore.dev>
In-Reply-To: <61552.rc284445048@nixpkgs.nixlore.dev>
References: <61552@nixpkgs.nixlore.dev> <61552.rc284445048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61552#discussion_r317989414
X-GitHub-Login: vikanezrimaya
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

@matthewbauer Except that curl-config won't work if you're cross-compiling to a different architecture, e.g. armv7l.
