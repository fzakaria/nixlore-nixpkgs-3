From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something happened to some part of font rendering on 17.09
Date: Sun, 10 Dec 2017 14:27:26 +0000
Message-ID: <31294.c350551990@nixpkgs.nixlore.dev>
In-Reply-To: <31294@nixpkgs.nixlore.dev>
References: <31294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31294#issuecomment-350551990
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this issue and now have a partial fix. A channel update may have helped, but it was not sufficient.
- `~/.Xresources` had a line setting the font (to "Iosevka Medium"), only after removing it, `configuration.nix` was in control.
- setting the monospace font to "Iosevka Term" in `configuration.nix` made font rendering fine in xterm, but resulted in very wide character padding in dmenu.
- setting the monospace font to "Iosevka" in `configuration.nix` works fine in the applications I use.
