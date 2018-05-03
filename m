From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: build with recent gcc
Date: Thu, 03 May 2018 16:14:44 +0000
Message-ID: <39929.c386350868@nixpkgs.nixlore.dev>
In-Reply-To: <39929@nixpkgs.nixlore.dev>
References: <39929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39929#issuecomment-386350868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39929&attempt_id=f34200ee-d9a0-44e1-be17-f1234d9b7fda)

Attempted: john

Partial log (click to expand)
```
 extern size_t strlen (const char *__s)
               ^~~~~~
truecrypt_fmt_plug.c:314:95: error: 'num_iterations' undeclared (first use in this function)
    pbkdf2_sha512((const unsigned char*)key_buffer[i], strlen(key_buffer[i]), psalt->salt, 64, num_iterations, key, sizeof(key), 0);
                                                                                               ^~~~~~~~~~~~~~
make[1]: *** [Makefile:520: truecrypt_fmt_plug.o] Error 1
make[1]: Leaving directory '/build/john-1.8.0-jumbo-1/src'
make: *** [Makefile:185: default] Error 2
builder for '/nix/store/h4w2nw75xh967jsq8pi7x3hhbmla5aml-john-1.8.0-jumbo-1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/h4w2nw75xh967jsq8pi7x3hhbmla5aml-john-1.8.0-jumbo-1.drv' failed
```
