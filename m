From: "jhhuh" <jhhuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yasr: init at 0.6.9
Date: Wed, 01 Mar 2017 13:20:42 +0000
Message-ID: <23188.rc103681043@nixpkgs.nixlore.dev>
In-Reply-To: <23188.rc103423159@nixpkgs.nixlore.dev>
References: <23188@nixpkgs.nixlore.dev> <23188.rc103423159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23188#discussion_r103681043
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/yasr/40_dectalk_extended_chars b/pkgs/applications/audio/yasr/40_dectalk_extended_chars
> @@ -0,0 +1,14 @@
> [...]
> ++++ yasr-0.6.9/yasr/tts.c	2012-02-05 10:59:06.059007839 +1100
> +@@ -281,6 +281,9 @@
> +   char *p = synth[tts.synth].unspeakable;
> +
> +   if (ch < 32) return 1;
> ++  /* characters with high bit set cause DECTALK to crash */
> ++  if (tts.synth == TTS_DECTALK && ch & 0x80)
> ++    return 1;

As I made in a comment, this piece is not written by me. I blindly took it from the YASR debian source package. I just checked that this fix is implemented in the current HEAD version (2013) of YASR [https://sourceforge.net/p/yasr/git/ci/master/tree/yasr/tts.c#l286](https://sourceforge.net/p/yasr/git/ci/master/tree/yasr/tts.c#l286). So I guess the author is well aware of all these patches, and it is just that the official release is stuck at the old version v0.6.9 in 2008.
