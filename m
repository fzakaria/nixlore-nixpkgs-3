From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Lua/luarocks packaging improvements
Date: Fri, 05 Jul 2019 17:05:48 +0000
Message-ID: <63108.c508817228@nixpkgs.nixlore.dev>
In-Reply-To: <63108@nixpkgs.nixlore.dev>
References: <63108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63108#issuecomment-508817228
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does have Lua shared objects, though, so it should have a LUA_CPATH entry. Typo?

Up to now the variables were set regardless of the patterns expanding to anything usable, apparently... so it worked for me to bisect the problem.  Of course, more real test would be like 6fdd3151 or more generally:
```
--command 'echo require \"http.tls\" | luajit'
```
