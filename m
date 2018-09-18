From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpack: Invoke /run/wrappers/bin/sendmail via execvp
Date: Tue, 18 Sep 2018 08:50:20 +0000
Message-ID: <46736.rc218347529@nixpkgs.nixlore.dev>
In-Reply-To: <46736.rc218049458@nixpkgs.nixlore.dev>
References: <46736@nixpkgs.nixlore.dev> <46736.rc218049458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46736#discussion_r218347529
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mpack/sendmail-via-execvp.diff b/pkgs/tools/networking/mpack/sendmail-via-execvp.diff
> @@ -0,0 +1,12 @@
> [...]
> ++++ mpack-1.6/unixpk.c	2018-09-16 12:57:14.104026964 +0200
> +@@ -254,8 +254,7 @@
> + #ifdef SCO
> +     execv("/usr/lib/mail/execmail", addr+start);
> + #else
> +-    execv("/usr/lib/sendmail", addr+start);
> +-    execv("/usr/sbin/sendmail", addr+start);
> ++    execvp("sendmail", addr+start);

Updated PR
