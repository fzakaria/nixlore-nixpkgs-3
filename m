From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yasr: init at 0.6.9
Date: Tue, 28 Feb 2017 10:33:30 +0000
Message-ID: <23188.rc103423252@nixpkgs.nixlore.dev>
In-Reply-To: <23188.patch.a0a144fdc4b0@nixpkgs.nixlore.dev>
References: <23188@nixpkgs.nixlore.dev> <23188.patch.a0a144fdc4b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23188#discussion_r103423252
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/yasr/10_fix_openpty_forkpty_declarations b/pkgs/applications/audio/yasr/10_fix_openpty_forkpty_declarations
> @@ -0,0 +1,25 @@
> [...]
> +@@ -317,8 +319,10 @@ extern void cfmakeraw(struct termios *);
> + /* login_tty.c prototypes */
> + extern int login_tty(int);
> + 
> ++#ifndef HAVE_FORKPTY
> + /* forkpty.c prototypes */
> + extern int forkpty(int *, char *, struct termios *, struct winsize *);
> ++#endif

As well as this one
