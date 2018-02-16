From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: enable pulseaudio by default
Date: Fri, 16 Feb 2018 09:19:58 +0000
Message-ID: <35005.c366182872@nixpkgs.nixlore.dev>
In-Reply-To: <35005@nixpkgs.nixlore.dev>
References: <35005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35005#issuecomment-366182872
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I am surprised. I thought firefox dropped support for ALSA before.

It still includes it, although according to irc.mozilla.org#media nobody's actually maintaining it.

>This flag does not trigger a firefox rebuild, so what is the effect of changing it from false to true?

It makes the wrapper include libpulseaudio so firefox can actually find it at runtime. Compare the "audio backend" entry in about:support to see the difference (or try using jitsi meet!) :)
