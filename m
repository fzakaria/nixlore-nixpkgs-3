From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] srt-vtt: init at 2019-01-03
Date: Sun, 20 Oct 2019 20:30:09 +0000
Message-ID: <70885.rc336795728@nixpkgs.nixlore.dev>
In-Reply-To: <70885.rc336793789@nixpkgs.nixlore.dev>
References: <70885@nixpkgs.nixlore.dev> <70885.rc336793789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70885#discussion_r336795728
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/srt-to-vtt-cl/fix-which-command.patch b/pkgs/tools/cd-dvd/srt-to-vtt-cl/fix-which-command.patch
> @@ -0,0 +1,8 @@
> +--- a/Makefile
> ++++ b/Makefile
> +@@ -1,4 +1,4 @@
> +-ERR = $(shell which clang++ >/dev/null; echo $$?)
> ++ERR = $(shell @which@/bin/which clang++ >/dev/null; echo $$?)

I'd do that in preference to adding dependencies to make the validation work, at least. If the derivation is doing its job right, it should be ensuring that whichever c++ compiler is needed is there 100% of the time (`stdenv` provides GCC's g++ out-of-the-box; if clang is needed, it should be an explicit dependency).
