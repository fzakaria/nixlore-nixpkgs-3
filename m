From: "sash-kan" <sash-kan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] FreeBSD packages: Init at 13.1
Date: Fri, 23 Sep 2022 11:35:29 +0000
Message-ID: <82131.c1256100663@nixpkgs.nixlore.dev>
In-Reply-To: <82131@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131#issuecomment-1256100663
X-GitHub-Login: sash-kan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the problem is that the [variable `SRCTOP`](https://github.com/Ericson2314/nixpkgs/blob/0c7af40f0d3663ccf6c6bb1cf6d9ba7cb51c5c25/pkgs/os-specific/bsd/freebsd/default.nix#L518) is substituted only when calling bmake for [`path`](https://github.com/Ericson2314/nixpkgs/blob/0c7af40f0d3663ccf6c6bb1cf6d9ba7cb51c5c25/pkgs/os-specific/bsd/freebsd/default.nix#L503).
and for [`extrapaths`](https://github.com/Ericson2314/nixpkgs/blob/0c7af40f0d3663ccf6c6bb1cf6d9ba7cb51c5c25/pkgs/os-specific/bsd/freebsd/default.nix#L504-L511) it remains empty.
