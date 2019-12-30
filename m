From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard-tools 1.0.20191226 / wireguard 0.0.20191226
Date: Mon, 30 Dec 2019 17:43:09 +0000
Message-ID: <76578.c569745189@nixpkgs.nixlore.dev>
In-Reply-To: <76578@nixpkgs.nixlore.dev>
References: <76578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76578#issuecomment-569745189
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! Apologies for the delay, I've been traveling the last few days with very patchy internet.

Looking at how the linux modules get added in `all-packages.nix` (with `linuxPackagesFor`), I think the assert will probably end up breaking stuff when `5.6` actually lands, so @zx2c4's suggestion of a noop makes a lot of sense. @Ma27 If you agree I'll open a new PR in a day or two addressing that.
