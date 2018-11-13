From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Tue, 13 Nov 2018 18:49:22 +0000
Message-ID: <22014.c438391161@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-438391161
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out that the audio issues boil down to the same essential problems as @jfrankenau explained: `dtparam=audio=on` is depending on device tree overlays as well, and is therefore totally ignored by the current vanilla kernel.

The kernel patch from @bkchr essentially enables `dtparam=audio=on` as a default, I can confirm it works.
Do you intend to upstream it as NixOS kernel patch?
