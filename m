From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] eflite: init at 0.4.1
Date: Fri, 03 Mar 2017 15:04:39 +0000
Message-ID: <23336.rc104169826@nixpkgs.nixlore.dev>
In-Reply-To: <23336.patch.ca13ef6826ce@nixpkgs.nixlore.dev>
References: <23336@nixpkgs.nixlore.dev> <23336.patch.ca13ef6826ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23336#discussion_r104169826
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/eflite/format.patch b/pkgs/applications/audio/eflite/format.patch
> @@ -0,0 +1,11 @@
> +--- eflite-0.4.1.orig/es.c	2017-03-02 14:38:36.009731423 +0100
> ++++ eflite-0.4.1/es.c	2017-03-02 14:39:06.285894934 +0100
> +@@ -449,7 +449,7 @@
> +   fclose(fp);
> +   if (flags & LOG_STDERR)
> +   {
> +-    fprintf(stderr, buf);
> ++    fprintf(stderr, "%s", buf);

How about `fputs(buf, stderr)`?
