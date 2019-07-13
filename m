From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdlib: init at 1.4.0
Date: Sat, 13 Jul 2019 08:48:30 +0000
Message-ID: <64685.rc303197407@nixpkgs.nixlore.dev>
In-Reply-To: <64685.patch.3f533508d810@nixpkgs.nixlore.dev>
References: <64685@nixpkgs.nixlore.dev> <64685.patch.3f533508d810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64685#discussion_r303197407
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tdlib/default.nix b/pkgs/development/libraries/tdlib/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  buildInputs = [ pkgs.gperf pkgs.openssl pkgs.readline pkgs.zlib ];
> +  nativeBuildInputs = [pkgs.cmake];
> +
> +  meta = with stdenv.lib; {
> +    description = "Cross-platform library for building Telegram clients";
> +    homepage = "https://core.telegram.org/tdlib/";
> +    license = [pkgs.stdenv.lib.licenses.boost];
> +    platforms = with pkgs.stdenv.lib.platforms; linux;

This can just be `platforms = platforms.linux;`
