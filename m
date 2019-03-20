From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/containers: create veths if only IPv6 is configured
Date: Wed, 20 Mar 2019 00:51:42 +0000
Message-ID: <57897.r216486326@nixpkgs.nixlore.dev>
In-Reply-To: <57897@nixpkgs.nixlore.dev>
References: <57897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57897#pullrequestreview-216486326
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This does not fix the actual problem. It might add the addresses to the containers network but not to the external interface.

Have a look at what I quickly hacked together on Sunday:

https://github.com/andir/nixpkgs/commit/04af592789ae53d7ca184587a0349daffb61196c

That solved the issue for me on one of the servers I temporarily updated to 19.03/unstable.
