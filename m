From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libmpack: fix darwin build
Date: Tue, 21 Nov 2017 23:13:03 +0000
Message-ID: <31759.c346191932@nixpkgs.nixlore.dev>
In-Reply-To: <31759@nixpkgs.nixlore.dev>
References: <31759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31759#issuecomment-346191932
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needs to be

```nix
(if lib.hasPrefix "luajit" lua.name then "CFLAGS=-lluajit-${lua.luaversion}" else "CFLAGS=-llua")
```
