From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchpatch: Allow using base64-encoded hash
Date: Tue, 03 Mar 2020 09:32:54 +0000
Message-ID: <81564.rc386895468@nixpkgs.nixlore.dev>
In-Reply-To: <81564.patch.01e352ac449d@nixpkgs.nixlore.dev>
References: <81564@nixpkgs.nixlore.dev> <81564.patch.01e352ac449d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81564#discussion_r386895468
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
> @@ -11,9 +11,13 @@ let
>  in
>  { stripLen ? 0, extraPrefix ? null, excludes ? [], includes ? [], revert ? false, ... }@args:
>  
> +let
> +  # Make base-64 encoded SRI hash filename-safe using RFC 4648 §5
> +  tmpname = lib.replaceStrings [ "+" "/" "=" ] [ "-" "_" "" ] args.sha256;

1. Some file systems do not support those in file names.
2. Wanted to use existing alternative mapping instead of inventing my own.
