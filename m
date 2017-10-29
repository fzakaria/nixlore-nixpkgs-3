From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incredibly ugly font rendering in NixOS when anti-aliasing is disabled
Date: Sun, 29 Oct 2017 14:07:18 +0000
Message-ID: <30085.c340264969@nixpkgs.nixlore.dev>
In-Reply-To: <30085@nixpkgs.nixlore.dev>
References: <30085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30085#issuecomment-340264969
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, using this evn variable `FREETYPE_PROPERTIES=truetype:interpreter-version=35` fixes fonts rendering in the most applications (notable exception chromium) without freetype recompiling. I'm using this setup
- autohint: false
- rgba: rgb
- hinting: true
- hintstyle: hintfull
- antialias: true (but false looks good too)
- lcdfilter: lcddefault
- liberation v1 fonts
