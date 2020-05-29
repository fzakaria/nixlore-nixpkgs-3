From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Fri, 29 May 2020 16:16:25 +0000
Message-ID: <73795.c636059912@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-636059912
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sauyon The `fonts.conf` file already contains `<dir prefix="xdg">fonts</dir>`, I  guess the main issue is that the system fonts are not read.

Hmm, that sounds like a reasonable compromise, we could add `<dir>/usr/share/fonts</dir>` and `<dir>/usr/local/share/fonts</dir>` (what [Arch package](https://www.archlinux.org/packages/extra/x86_64/fontconfig/) has). It would be less hermetic but at least the fonts should not be able to break compatibility.
