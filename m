From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86plus: 5.0.1-coreboot-002 -> 5.31b
Date: Tue, 19 Jan 2021 11:36:24 +0000
Message-ID: <85790.rc560113348@nixpkgs.nixlore.dev>
In-Reply-To: <85790.rc559746482@nixpkgs.nixlore.dev>
References: <85790@nixpkgs.nixlore.dev> <85790.rc559746482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85790#discussion_r560113348
X-GitHub-Login: SuperSandro2000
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

> since licenses.gpl2 exists, that's what i'd go with

Since you created that PR this license got deprecated and should no be used anymore.
