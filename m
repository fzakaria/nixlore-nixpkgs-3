From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retroarch: update to 0.9.9.7
Date: Thu, 26 Dec 2013 12:44:12 +0000
Message-ID: <1384.c31220088@nixpkgs.nixlore.dev>
In-Reply-To: <1384@nixpkgs.nixlore.dev>
References: <1384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1384#issuecomment-31220088
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why move the meta attrset away from the end of the expression? I know it can be argued that meta is just as well placed next to the name attribute, but until that is discussed/voted on I would like to package expressions look as similar as possible. In other words, plese keep the meta attrset at the bottom.

Hm, I see that upstream didn't make a proper release with a 0.9.9.7 tag, so we must use git commit id instead of a tarball URL :/ https://github.com/libretro/RetroArch/tags

@iyzsong: Maybe you could ask them to add the release tag? :-)

Are you sure $(out) is expanded properly here (I don't think so): `configureFlags = "--global-config-dir=$(out)/etc"`
If you want to expand shell variables it must be done in a shell code snippet like preConfigure. See 
http://comments.gmane.org/gmane.linux.distributions.nixos/10871 for a discussion on this.
