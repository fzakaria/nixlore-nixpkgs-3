From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium hiDPISupport ineffectual
Date: Tue, 04 Aug 2015 14:24:00 +0000
Message-ID: <4174.c127630013@nixpkgs.nixlore.dev>
In-Reply-To: <4174@nixpkgs.nixlore.dev>
References: <4174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4174#issuecomment-127630013
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried this on a 27" 3840x2160 monitor (163dpi). If I put nothing on the command line then enabling hiDPI still has no effect vs. the default the build options, but `--force-device-scale-factor` works. On this same monitor and video card under Debian jessie with the official Chrome build, I got appropriate scaling automatically.

Current hypothesis: X is misreporting my screen dimensions and this isn't a Chromium bug at all. I'll investigate more this evening.
