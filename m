From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Mingw fixes
Date: Sat, 21 Jul 2018 13:56:04 +0000
Message-ID: <43890.rc204211530@nixpkgs.nixlore.dev>
In-Reply-To: <43890.patch.1e41fc8ded01@nixpkgs.nixlore.dev>
References: <43890@nixpkgs.nixlore.dev> <43890.patch.1e41fc8ded01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43890#discussion_r204211530
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/dejavu-fonts/default.nix b/pkgs/data/fonts/dejavu-fonts/default.nix
> @@ -19,8 +19,6 @@ let
>      # DejaVu changes are in public domain
>      # See http://dejavu-fonts.org/wiki/License for details
>      license = stdenv.lib.licenses.free;
> -
> -    platforms = stdenv.lib.platforms.unix;

Set it to `all` instead of deleting or it won't be built on Hydra.
