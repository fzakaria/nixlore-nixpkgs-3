From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] testdisk: deduplicating testdisk/photorec
Date: Mon, 14 Oct 2019 11:15:32 +0000
Message-ID: <69945.rc334432081@nixpkgs.nixlore.dev>
In-Reply-To: <69945.patch.bda58c465d57@nixpkgs.nixlore.dev>
References: <69945@nixpkgs.nixlore.dev> <69945.patch.bda58c465d57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69945#discussion_r334432081
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/testdisk/default.nix b/pkgs/tools/system/testdisk/default.nix
> @@ -7,8 +7,8 @@
>  , libjpeg
>  , zlib
>  , libewf
> -, enableNtfs ? false, ntfs3g ? null
> -, enableExtFs ? false, e2fsprogs ? null
> +, enableNtfs ? stdenv.isDarwin, ntfs3g ? null

Oh. This should be the opposite actually.
