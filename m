From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: unbreak w/musl via upstream commits
Date: Thu, 24 Jan 2019 17:23:36 +0000
Message-ID: <54464.rc250702880@nixpkgs.nixlore.dev>
In-Reply-To: <54464.patch.cd836b57ecc1@nixpkgs.nixlore.dev>
References: <54464@nixpkgs.nixlore.dev> <54464.patch.cd836b57ecc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54464#discussion_r250702880
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -54,6 +54,12 @@ stdenv.mkDerivation rec {
> [...]
>      # https://sourceware.org/bugzilla/show_bug.cgi?id=22868
>      ./gold-symbol-visibility.patch
> +
> +    # https://sourceware.org/bugzilla/show_bug.cgi?id=23428
> +    # un-break features so linking against musl doesn't produce crash-only binaries
> +    ./0001-x86-Add-a-GNU_PROPERTY_X86_ISA_1_USED-note-if-needed.patch
> +    ./0001-x86-Properly-merge-GNU_PROPERTY_X86_ISA_1_USED.patch
> +    ./0001-x86-Properly-add-X86_ISA_1_NEEDED-property.patch

Is it possible to use fetchurl for any of these or did you patch them locally?
