From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: cc-wrapper: -nostdlib doessn't mean not C++
Date: Tue, 04 Aug 2020 06:50:47 +0000
Message-ID: <85513.c668414379@nixpkgs.nixlore.dev>
In-Reply-To: <85513@nixpkgs.nixlore.dev>
References: <85513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85513#issuecomment-668414379
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well does `-nostdlib` actually affect lookup paths, or just what libraries are linked by the default? [gcc.gnu.org/onlinedocs/gcc/Link-Options.html](https://gcc.gnu.org/onlinedocs/gcc/Link-Options.html) doen't mention search paths so I think it's just the latter.

It skip linking startup files, search paths are kept intact. The following builds:
```console
$ printf '#include <optional>\n extern \"C\" { void _start(){} }' | g++  -nostdlib -o foo -xc++ -
```
