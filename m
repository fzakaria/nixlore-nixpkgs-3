From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: openssl / libcrypto error
Date: Sun, 12 Feb 2017 21:28:36 +0000
Message-ID: <20726.c279250618@nixpkgs.nixlore.dev>
In-Reply-To: <20726@nixpkgs.nixlore.dev>
References: <20726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20726#issuecomment-279250618
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nm -D result/lib/x86_64-linux-gnu/libcrypto.so.1.0.0 | grep OPENSSL_1
0000000000000000 A OPENSSL_1.0.0
0000000000000000 A OPENSSL_1.0.1
```

```
nm -D result/lib/x86_64-linux-gnu/libcrypto.so.1.0.0 | grep ENGINE_load_builtin_engines
00000000000dc400 T ENGINE_load_builtin_engines
```
