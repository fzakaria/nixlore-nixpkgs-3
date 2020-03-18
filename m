From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ripcord:_make_version_overriding_easier_by_allo?= =?utf-8?q?wing_version_and_hash_=E2=80=A6?=
Date: Wed, 18 Mar 2020 02:24:13 +0000
Message-ID: <82799.rc394072409@nixpkgs.nixlore.dev>
In-Reply-To: <82799.patch.de671f810b37@nixpkgs.nixlore.dev>
References: <82799@nixpkgs.nixlore.dev> <82799.patch.de671f810b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82799#discussion_r394072409
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
> @@ -6,11 +6,12 @@
> [...]
>    version = "0.4.24";
> +  imageHash = "0rscmnwxvbdl0vfx1pz7x5gxs9qsjk905zmcad4f330j5l5m227z";
>  
>    src = let
>      appimage = fetchurl {
>        url = "https://cancel.fm/dl/Ripcord-${version}-x86_64.AppImage";
> -      sha256 = "0rscmnwxvbdl0vfx1pz7x5gxs9qsjk905zmcad4f330j5l5m227z";
> +      sha256 = "${imageHash}";

This doesn't do what you expect it to. Overriding both `version` and `imageHash` will still result in it using the old source
