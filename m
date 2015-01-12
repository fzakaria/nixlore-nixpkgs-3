From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontforge needs libpng at runtime
Date: Mon, 12 Jan 2015 10:05:45 +0000
Message-ID: <5716.c69548986@nixpkgs.nixlore.dev>
In-Reply-To: <5716@nixpkgs.nixlore.dev>
References: <5716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5716#issuecomment-69548986
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I see, it's opened by `libgutils.so` and not by `bin/fontforge` directly. That's easy to work around, but most other libs are only dlopened as well, which will cause problems (it retains references to almost none of the libs detected in configure phase). I found the `--with-regular-link` configure option that should fix that, but for some reason fontforge fails to build with it.

The source is quite old, so I tried updating to the latest release (20141230), but it's really adverse to nix-like packaging, trying to download git sources for its tools, etc. I haven't managed to make it configure yet....
