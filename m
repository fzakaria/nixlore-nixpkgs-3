From: "KaiHa" <KaiHa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg: take libusb include path from pkg-config
Date: Sun, 23 Oct 2016 06:43:27 +0000
Message-ID: <19734.c255572576@nixpkgs.nixlore.dev>
In-Reply-To: <19734@nixpkgs.nixlore.dev>
References: <19734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19734#issuecomment-255572576
X-GitHub-Login: KaiHa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for being so unspecific about which part of gpg2 is needing the libusb. It is the _scdaemon_ that is linked against libusb. The scdaemon manages smartcards. I have run `ldd $(dirname $(dirname $(readlink -f $(which gpg2))))/libexec/scdaemon` on it and at least on my system it is linked to _libusb-1.0_.
