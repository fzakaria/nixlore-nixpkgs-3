From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] srt-vtt: init at 2019-01-03
Date: Sun, 20 Oct 2019 19:48:48 +0000
Message-ID: <70885.rc336793917@nixpkgs.nixlore.dev>
In-Reply-To: <70885.rc336793789@nixpkgs.nixlore.dev>
References: <70885@nixpkgs.nixlore.dev> <70885.rc336793789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70885#discussion_r336793917
X-GitHub-Login: ericdallo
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

I see... So do you think I should remove this verification in this patch file?
