From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: Enable configuring permissions of home dir
Date: Sat, 08 Feb 2020 15:07:44 +0000
Message-ID: <76552.c583744658@nixpkgs.nixlore.dev>
In-Reply-To: <76552@nixpkgs.nixlore.dev>
References: <76552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76552#issuecomment-583744658
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This reminds me that @aszlig wrote about a "directories" module in [#59988 (comment)](https://github.com/NixOS/nixpkgs/pull/59988#issuecomment-533868004). I think having something like that in NixOS would be nice, and help with issues like this.

For things like eg. runtime or state directories, systemd can already handle this (as @doronbehar mentioned), but AFAIK it only applies to those standard directory layouts and not arbitrary directories. The module above however is fairly complex (mainly because it also supports POSIX ACLs), so I'm not really sure whether it would be worth introducing additional complexity if it's only used for like 2 modules.

Addendum: One advantage of that module would have however, is that it would prevent race conditions regarding mkdir/chmod calls and it also allows to configure permissions of leading directories in a hierarchical way, so if there would be more NixOS modules where this would be useful, I might reconsider upstreaming.
