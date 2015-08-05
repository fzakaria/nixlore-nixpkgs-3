From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium hiDPISupport ineffectual
Date: Wed, 05 Aug 2015 03:06:23 +0000
Message-ID: <4174.c127828690@nixpkgs.nixlore.dev>
In-Reply-To: <4174@nixpkgs.nixlore.dev>
References: <4174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4174#issuecomment-127828690
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I was at least partly right. `xdpyinfo` was incorrectly reporting 96dpi. After manually overriding that with `xrandr --dpi 163` I get properly scaled fonts in Chrome UI controls (tabs, etc), but I still need to use `--force-device-scale-factor` to get properly-scaled page content.
