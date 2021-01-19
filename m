From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86plus: 5.0.1-coreboot-002 -> 5.31b
Date: Tue, 19 Jan 2021 05:13:43 +0000
Message-ID: <85790.rc559918178@nixpkgs.nixlore.dev>
In-Reply-To: <85790.rc559746482@nixpkgs.nixlore.dev>
References: <85790@nixpkgs.nixlore.dev> <85790.rc559746482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85790#discussion_r559918178
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/memtest86+/default.nix b/pkgs/tools/misc/memtest86+/default.nix
> @@ -1,31 +1,28 @@
> [...]
> -  meta = {
> -    homepage = "http://www.memtest.org/";
> -    description = "A tool to detect memory errors";
> -    license = stdenv.lib.licenses.gpl2;
> +  meta = with stdenv.lib; {
> +    homepage = "https://www.memtest.org/";
> +    description = "An advanced memory diagnostic tool";
> +    license = licenses.gpl2;

neither?
here's the header from `main.c`
```
/*
 * MemTest86+ V5 Specific code (GPL V2.0)
 * By Samuel DEMEULEMEESTER, sdemeule@memtest.org
 * http://www.canardpc.com - http://www.memtest.org
 * ------------------------------------------------
 * main.c - MemTest-86  Version 3.5
 *
 * Released under version 2 of the Gnu Public License.
 * By Chris Brady
 */
```
maybe that's implicitly `gpl2Only`, but since `licenses.gpl2` exists, that's what i'd go with

note: the license text is not included in the provided source archive
