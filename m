From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snd_pcm_oss module not found
Date: Thu, 21 Feb 2019 15:37:59 +0000
Message-ID: <54074.c466046108@nixpkgs.nixlore.dev>
In-Reply-To: <54074@nixpkgs.nixlore.dev>
References: <54074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54074#issuecomment-466046108
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point. I'd say `enableOSSEmulation` should probably default to false regardless of pulseaudio — the OSS emulation hasn't actually been working for a while, and it can be done in a more versatile (e.g. not blocking other sound) way in user space using `aoss`.
