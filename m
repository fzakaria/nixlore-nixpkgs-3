From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptask: init at 1.0.0
Date: Fri, 24 Feb 2017 15:00:14 +0000
Message-ID: <23062.rc102957279@nixpkgs.nixlore.dev>
In-Reply-To: <23062.rc102914900@nixpkgs.nixlore.dev>
References: <23062@nixpkgs.nixlore.dev> <23062.rc102914900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23062#discussion_r102957279
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ptask/tw-version.patch b/pkgs/applications/misc/ptask/tw-version.patch
> @@ -0,0 +1,11 @@
> +--- a/src/tw.c	2017-02-21 22:56:19.289037608 +0100
> ++++ b/src/tw.c	2017-02-21 22:57:04.726814256 +0100
> +@@ -116,7 +116,7 @@
> + 	    || !strcmp(ver, "2.3.0")
> + 	    || !strcmp(ver, "2.4.0")
> + 	    || !strcmp(ver, "2.4.1")
> +-	    || !strcmp(ver, "2.5.0"))
> ++	    || !strcmp(ver, "2.5.1"))

I haven't had the time yet to contribute it upstream. `ptask` has a `--force` switch to circumvent this check, but this obviously degrades usability. It does work, though, as 2.5.1 is a maintenance release. I would leave the patch until it is fixed upstream. As `ptask` is meant to be a graphical interface, it does not make a lot of sense to force the user to go back to the terminal to make it work.
