From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] memtest86-efi: init at 8.0
Date: Sun, 05 May 2019 10:53:42 +0000
Message-ID: <60967.rc281015862@nixpkgs.nixlore.dev>
In-Reply-To: <60967.rc281013100@nixpkgs.nixlore.dev>
References: <60967@nixpkgs.nixlore.dev> <60967.rc281013100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60967#discussion_r281015862
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/memtest86/default.nix b/pkgs/tools/misc/memtest86/default.nix
> @@ -1,32 +1,51 @@
> [...]
>      description = "A tool to detect memory errors, to be run from a bootloader";
> -    broken = true;
> +    # The Memtest86 License for the Free Edition states,
> +    # "MemTest86 Free Edition is free to download with no restrictions on usage".
> +    # However the source code for Memtest86 does not appear to be available.
> +    #
> +    # https://www.memtest86.com/license.htm
> +    license = licenses.unfreeRedistributable;

The license page on the memtest86.com site is completely lacking any sort of helpful information.

The redistribution story is clarified a little in a response on their forum:

https://www.passmark.com/forum/memtest86/44494-version-8-1-distribution-file-is-not-versioned?p=44505#post44505

> Yes, if you want to re-distribute the binary packages that is OK. But we can't offer any technical support on the old releases, nor want to encourage people to use old software.
