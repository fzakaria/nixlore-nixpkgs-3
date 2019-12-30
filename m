From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: propagate openssl and libuv
Date: Mon, 30 Dec 2019 23:50:25 +0000
Message-ID: <76717.c569829546@nixpkgs.nixlore.dev>
In-Reply-To: <76717@nixpkgs.nixlore.dev>
References: <76717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76717#issuecomment-569829546
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

according to the libwebsockets.pc, this is intended behavior:

```
prefix="/nix/store/0xdhyq4hj6ypa0lrsqnasz5cnjcjxr61-libwebsockets-3.2.0"
exec_prefix=${prefix}
libdir=${exec_prefix}/lib
includedir=${prefix}/include

Name: libwebsockets
Description: Websockets server and client library
Version: 3.2.0

Libs: -L${libdir} -lwebsockets
Cflags: -I${includedir}
```
if openssl and libuv were meant to be propagated, you would see another line like:
```
Libs.private: -luv -ldl -lssl -lcrypto
```
