From: "clevinson" <clevinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdk-pixbuf 2.31.7 does not build on Darwin
Date: Sun, 04 Oct 2015 21:54:38 +0000
Message-ID: <10136.c145391702@nixpkgs.nixlore.dev>
In-Reply-To: <10136@nixpkgs.nixlore.dev>
References: <10136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10136#issuecomment-145391702
X-GitHub-Login: clevinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was getting the exact same problem with 2.31.7 on OS X.

However, bumping to 2.32.0 (a la https://github.com/NixOS/nixpkgs/commit/23f75e9bb05454d0af44fc823a19c57eafd967e3) works for me.

I just updated the `gdk-pixbuf/default.nix` file in my local nixpkgs repo to fetch 2.32.0 with an updated sha256 hash and ran:
`nix-env -f $NIXPKGS -i gdk-pixbuf`

@jwiegley @gfxmonk it seems strange to me that 2.32.0 didn't work for either of you.  Did you do something different?
