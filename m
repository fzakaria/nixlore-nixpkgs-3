From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objconv: 2.16 -> 2.44
Date: Sun, 19 Mar 2017 19:25:42 +0000
Message-ID: <23817.rc106815840@nixpkgs.nixlore.dev>
In-Reply-To: <23817.patch.cf3e1380242a@nixpkgs.nixlore.dev>
References: <23817@nixpkgs.nixlore.dev> <23817.patch.cf3e1380242a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23817#discussion_r106815840
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/objconv/default.nix b/pkgs/development/tools/misc/objconv/default.nix
> @@ -1,26 +1,39 @@
> [...]
>    meta = with stdenv.lib; {
> -    description = "Used for converting object files between COFF/PE, OMF, ELF and Mach-O formats for all 32-bit and 64-bit x86 platforms.";
> +    description = "Object and executable file converter, modifier and disassembler";
>      homepage = http://www.agner.org/optimize/;
>      license = licenses.gpl2;
> -    maintainers = with maintainers; [ vrthra ];
> +    maintainers = with maintainers; [ orivej vrthra ];
>      platforms = with platforms; unix;

Should be platforms = platforms.unix; as it is only one platform listing, not multiple
