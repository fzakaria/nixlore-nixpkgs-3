From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Make "localizations" sane again
Date: Thu, 03 May 2018 20:00:32 +0000
Message-ID: <37012.rc185919550@nixpkgs.nixlore.dev>
In-Reply-To: <37012.rc185701414@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev> <37012.rc185701414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012#discussion_r185919550
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiconv/setup-hook.sh b/pkgs/development/libraries/libiconv/setup-hook.sh
> @@ -0,0 +1,7 @@
> +# libiconv must be listed in load flags on non-Glibc
> +# it doesn't hurt to have it in Glibc either though
> +iconvLdflags() {
> +    export NIX_LDFLAGS="$NIX_LDFLAGS -liconv"

Did this get cross support with the "role" stuff? I thought it did.
