From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bind fails to install on OS X (darwin)
Date: Thu, 12 May 2016 22:07:36 +0000
Message-ID: <15279.c218900189@nixpkgs.nixlore.dev>
In-Reply-To: <15279@nixpkgs.nixlore.dev>
References: <15279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15279#issuecomment-218900189
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configure is failing to find libcrypto, because it is looking in openssl-dev/lib instead of openssl/lib:

```
clang-3.7: error: no such file or directory: '/nix/store/41x4qgc8kjnkn47vl3wfdgp64x01r84l-openssl-1.0.2h-dev/lib/libcrypto.a'
```

@dezgeg could this be related to f34655e28cedb36acbf608bbeff96e5a91290b26?
