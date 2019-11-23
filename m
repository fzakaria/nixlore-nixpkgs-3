From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] (compilers): add version and pname
Date: Sat, 23 Nov 2019 20:57:09 +0000
Message-ID: <67284.rc349889684@nixpkgs.nixlore.dev>
In-Reply-To: <67284.rc349885907@nixpkgs.nixlore.dev>
References: <67284@nixpkgs.nixlore.dev> <67284.rc349885907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67284#discussion_r349889684
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -96,6 +96,7 @@ stdenv.mkDerivation {
>    name = targetPrefix
>      + (if name != "" then name else stdenv.lib.removePrefix targetPrefix "${ccName}-wrapper")
>      + (stdenv.lib.optionalString (cc != null && ccVersion != "") "-${ccVersion}");
> +  version = ccVersion;

OK, I've added a null check. We still have the minor issue that a null cc will result in a null version attribute rather than a missing one, which seems to be against convention. I don't know an elegant way to conditionally add an attribute to the derivation...
