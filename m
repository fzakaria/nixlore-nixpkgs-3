From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpack: Invoke /run/wrappers/bin/sendmail via execvp
Date: Mon, 17 Sep 2018 12:31:34 +0000
Message-ID: <46736.rc218049458@nixpkgs.nixlore.dev>
In-Reply-To: <46736.patch.6d97096d8bf9@nixpkgs.nixlore.dev>
References: <46736@nixpkgs.nixlore.dev> <46736.patch.6d97096d8bf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46736#discussion_r218049458
X-GitHub-Login: Mic92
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

It might be sensible to fallback to the old behavior like this:

```diff
+    execvp("sendmail", addr+start);
     execv("/usr/lib/sendmail", addr+start);
     execv("/usr/sbin/sendmail", addr+start);
```

then it would almost behave the same on non-nixos platforms if PATH is empty.
