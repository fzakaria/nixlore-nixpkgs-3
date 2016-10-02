From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: getaddrinfo only returns ipv4 address for localhost even if ipv6 is enabled
Date: Sun, 02 Oct 2016 20:59:07 +0000
Message-ID: <19148.c250995581@nixpkgs.nixlore.dev>
In-Reply-To: <19148@nixpkgs.nixlore.dev>
References: <19148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19148#issuecomment-250995581
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same issue can be demonstrated with `getent ahosts localhost`. Note that it works in a docker archlinux container on NixOS (using `--net host`), which means that the network stack itself is not the problem since the container shares the network stack with the host.
