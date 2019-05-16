From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] termite: 15, minor patch follow-up
Date: Thu, 16 May 2019 02:25:06 +0000
Message-ID: <61572.rc284518351@nixpkgs.nixlore.dev>
In-Reply-To: <61572.rc284503574@nixpkgs.nixlore.dev>
References: <61572@nixpkgs.nixlore.dev> <61572.rc284503574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61572#discussion_r284518351
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/termite/default.nix b/pkgs/applications/misc/termite/default.nix
> @@ -1,20 +1,25 @@
> [...]
> +    sha256 = "0hp1x6lj098m3jgna274wv5dv60lnzg22297di68g4hw9djjyd2k";
>      fetchSubmodules = true;
>    };
>  
>    # https://github.com/thestinger/termite/pull/516
>    patches = [ ./url_regexp_trailing.patch ./add_errno_header.patch
> -              ] ++ stdenv.lib.optional stdenv.isDarwin ./remove_ldflags_macos.patch;
> +    # Fix off-by-one in select_text() on libvte >= 0.55.0

It's from upstream's tree so I would expect it to be included in the next release.  Will add a note, thanks!
