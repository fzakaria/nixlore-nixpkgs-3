From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quassel build is broken
Date: Sun, 27 Jul 2014 06:39:13 +0000
Message-ID: <3385.c50257233@nixpkgs.nixlore.dev>
In-Reply-To: <3385@nixpkgs.nixlore.dev>
References: <3385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3385#issuecomment-50257233
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, turns out, this one is pretty easy. The commit to blame is 6d13d1e521ead3d608ae12db80dc9e19485316cc by @pSub which is probably OK when one has separate daemon and client, but breaks monolithic build (which is the default, BTW). It was merged around 2014-07-10.
