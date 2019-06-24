From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.bit32: Tiny patch to fix a LuaJIT-incompatible declaration
Date: Mon, 24 Jun 2019 10:40:16 +0000
Message-ID: <63569.c504956595@nixpkgs.nixlore.dev>
In-Reply-To: <63569@nixpkgs.nixlore.dev>
References: <63569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63569#issuecomment-504956595
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, `disabled` is completely removed, so the module makes sense on all versions, right?  It's a bit messy, as 5.1 (and LuaJIT) didn't have builtin `bit32` yet, 5.2 officially added it and 5.3 deprecated it.  Moreover LuaJIT has `bit` which also exists as a [library](https://bitop.luajit.org/) for other versions.
