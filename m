From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.bit32: Tiny patch to fix a LuaJIT-incompatible declaration
Date: Mon, 24 Jun 2019 02:18:18 +0000
Message-ID: <63569.c504816324@nixpkgs.nixlore.dev>
In-Reply-To: <63569@nixpkgs.nixlore.dev>
References: <63569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63569#issuecomment-504816324
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat it should do, although I haven't checked. I'll do that shortly.

@teto you have it the wrong way around -- bit32 was added as a builtin module in Lua 5.2, and backported as a stand-alone module for 5.1.

I was mostly just being conservative in adding the `isLuaJIT` check to `disabled` originally, as I didn't want to diagnose the compile warning at that point (wanted to focus on moving the larger PR along). LuaJIT is ultimately API and ABI compatible with Lua 5.1, and as this stand-alone bit32 module is meant to target 5.1, it should work fine.
