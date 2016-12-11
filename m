From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nghttp2: 1.16.1 -> 1.17.0
Date: Sun, 11 Dec 2016 17:55:30 +0000
Message-ID: <21029.c266296436@nixpkgs.nixlore.dev>
In-Reply-To: <21029@nixpkgs.nixlore.dev>
References: <21029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21029#issuecomment-266296436
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 
I'd rather keep the possibility of building with those inputs.
It would allow users to build the libnghttp2_asio C++ library (needs boost). Or reduce heap fragmentation with long-running processes when using nghttpd or nghttpx on a webserver (my own case -- needs jemalloc).

Replacing `buildInputs = [ openssl libev zlib ];` with the following should do the trick :

```nix
  buildInputs = [ openssl libev zlib ]
    ++ optional (!isNull jansson) jansson
    ++ optional (!isNull boost) boost
    ++ optional (!isNull libxml2) libxml2
    ++ optional (!isNull jemalloc) jemalloc;
```
