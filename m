From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coccinelle: 1.0.0-r23 -> 1.0.6
Date: Sun, 05 Mar 2017 10:09:46 +0000
Message-ID: <23460.rc104308956@nixpkgs.nixlore.dev>
In-Reply-To: <23460.patch.35a6396f8e79@nixpkgs.nixlore.dev>
References: <23460@nixpkgs.nixlore.dev> <23460.patch.35a6396f8e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23460#discussion_r104308956
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coccinelle/default.nix b/pkgs/development/tools/misc/coccinelle/default.nix
> @@ -1,36 +1,37 @@
> [...]
> -    makeWrapper
>    ];
>  
> -  # TODO: is the generation of this wrapper truly/still needed?
> -  # I don't have a non-NixOS system, so I cannot verify this, but shouldn't
> -  # libpython know where to find its modules? (the path is for example in
> -  # its Sys-module).
> -  postInstall =

that's indeed silly. Python should always be able to find its own module...
