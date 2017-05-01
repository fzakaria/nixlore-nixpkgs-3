From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luasec: Use old 0.6pre version for lua 5.1
Date: Mon, 01 May 2017 13:55:09 +0000
Message-ID: <25388.c298337194@nixpkgs.nixlore.dev>
In-Reply-To: <25388@nixpkgs.nixlore.dev>
References: <25388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25388#issuecomment-298337194
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is some misunderstanding among voidlinux devs.  I see no evidence that luasec 0.6 dropped support for lua 5.1 &ndash; the official announcement states "adding support for 5.2 and 5.3" and the rockspec [shows](https://github.com/brunoos/luasec/blob/master/luasec-0.6-1.rockspec#L14) requirement `>= 5.1`.

Moreover, I have parts of knot-resolver that won't work without luasec, and luasec 0.6 + luajit (using language 5.1) works OK.  I suspect the problem is specific to prosody.
