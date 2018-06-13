From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powershell: fix the build
Date: Wed, 13 Jun 2018 07:44:32 +0000
Message-ID: <41907.rc194983450@nixpkgs.nixlore.dev>
In-Reply-To: <41907.rc194982115@nixpkgs.nixlore.dev>
References: <41907@nixpkgs.nixlore.dev> <41907.rc194982115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41907#discussion_r194983450
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
> @@ -31,7 +32,7 @@ stdenv.mkDerivation rec {
>      mkdir -p $out/share/powershell
>      cp -r * $out/share/powershell
>      rm $out/share/powershell/DELETE_ME_TO_DISABLE_CONSOLEHOST_TELEMETRY
> -    makeWrapper $out/share/powershell/pwsh $out/bin/pwsh --prefix ${platformLdLibraryPath} : "${stdenv.lib.makeLibraryPath [ libunwind libuuid icu openssl curl ]}" \
> +    makeWrapper $out/share/powershell/pwsh $out/bin/pwsh --prefix ${platformLdLibraryPath} : "${stdenv.lib.makeLibraryPath libraries}" \

Yes, they are not explicitly linked to this libraries, that's why this approach was used in the first place.

This patch doesn't change that, just adds more libraries that /for some reason/ weren't an issue before.
