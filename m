From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Thu, 10 Dec 2020 14:55:26 +0000
Message-ID: <63720.c742571333@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-742571333
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But currently at least ssdm and lightdm are not build for aarch64 from the current unstable because of #106558.

Afaik neither ssdm nor lightdm depend on `psautohint`. I suspect the failure is cropping up because `noto-fonts-emoji` which requires `psautohint` to build is enabled for some reason. The most likely explanation for this would be if `fonts.enableDefaultFonts` is true. This could be a workaround for now or of course overriding the offending package.
