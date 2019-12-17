From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kresd: Unified listen declarations
Date: Tue, 17 Dec 2019 11:23:38 +0000
Message-ID: <75803.c566500638@nixpkgs.nixlore.dev>
In-Reply-To: <75803@nixpkgs.nixlore.dev>
References: <75803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75803#issuecomment-566500638
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat my motivation was to listen to all interfaces on port 53. systemd sockets allow to specify a port without an address which makes the bind to wildcard address. On another setup, I'm currently using `unbound` (on a high port) behind `dnsmasq` (on port 53). I will replace this with `kresd` soon. Therefore an alternative port is needed, too.
