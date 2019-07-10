From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-utilities: init at 4.17.1
Date: Wed, 10 Jul 2019 08:12:01 +0000
Message-ID: <64453.rc301936440@nixpkgs.nixlore.dev>
In-Reply-To: <64453.rc301861679@nixpkgs.nixlore.dev>
References: <64453@nixpkgs.nixlore.dev> <64453.rc301861679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64453#discussion_r301936440
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cpp-utilities/default.nix b/pkgs/development/libraries/cpp-utilities/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/Martchus/cpp-utilities";
> +    description = "Common C++ classes and routines used by @Martchus' applications featuring argument parser, IO and conversion utilities";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ doronbehar ];
> +    platforms   = platforms.all;

Actually, the author explicitly states that the library does support being compiled on OSx so it would have been nice to fix this small issue somehow. It should be possible to add an `if` statement and change the hash based on `stdenv.isDarwin` right?

I'll commit this suggestion and hopefully someone using Darwin will find a workaround in the future. I don't have the means to test workarounds for this anyway.
