From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS closure size reduction
Date: Wed, 13 May 2015 09:40:32 +0000
Message-ID: <7117.c101595106@nixpkgs.nixlore.dev>
In-Reply-To: <7117@nixpkgs.nixlore.dev>
References: <7117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7117#issuecomment-101595106
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably not easy to get rid of all references to the non-interactive version because that's what stdenv uses. So any build that stores `${stdenv.shell}` somewhere will get the non-interactive version.

BTW, it might load slightly faster due to the absence of readline/ncurses.
