From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yasr: init at 0.6.9
Date: Tue, 28 Feb 2017 10:33:07 +0000
Message-ID: <23188.rc103423159@nixpkgs.nixlore.dev>
In-Reply-To: <23188.patch.a0a144fdc4b0@nixpkgs.nixlore.dev>
References: <23188@nixpkgs.nixlore.dev> <23188.patch.a0a144fdc4b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23188#discussion_r103423159
X-GitHub-Login: Mic92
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

This patch sounds useful from the description. Do you know if it was reported upstream?
