From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qtikz: unstable-20161122 -> 0.12
Date: Wed, 05 Jun 2019 21:56:00 +0000
Message-ID: <62733.rc290951417@nixpkgs.nixlore.dev>
In-Reply-To: <62733.patch.3277a77ebb86@nixpkgs.nixlore.dev>
References: <62733@nixpkgs.nixlore.dev> <62733.patch.3277a77ebb86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62733#discussion_r290951417
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ktikz/default.nix b/pkgs/applications/graphics/ktikz/default.nix
> @@ -1,70 +1,57 @@
> [...]
>  
> -    # qmake command:
> -    QMAKECOMMAND = qmake
> -    # lrelease command:
> -    LRELEASECOMMAND = lrelease
> -    # qcollectiongenerator command:
> -    QCOLLECTIONGENERATORCOMMAND = qhelpgenerator
> +  patches = [ (fetchurl {

This should be `fetchpatch`. GitHub sometimes changes the diff style so we need to process it to preserve hash.
