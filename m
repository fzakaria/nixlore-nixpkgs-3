From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl: (48) An unknown option was passed in to libcurl
Date: Fri, 04 May 2018 14:14:02 +0000
Message-ID: <39949.c386614652@nixpkgs.nixlore.dev>
In-Reply-To: <39949@nixpkgs.nixlore.dev>
References: <39949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39949#issuecomment-386614652
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill, indeed -- 7.56.1 vs. 7.59:
```
deepfire@andromedae:~/nixpkgs$ curl -V
curl 7.59.0 (x86_64-pc-linux-gnu) libcurl/7.56.1 OpenSSL/1.0.2o zlib/1.2.11 libssh2/1.8.0 nghttp2/1.24.0
...
deepfire@andromedae:~/nixpkgs$ ldd `which curl`
        linux-vdso.so.1 (0x00007fff6a7fd000)
        libcurl.so.4 => /nix/store/2mh5y8mrxj6f98p6hmmkzfzsg8gybb04-curl-7.56.1/lib/libcurl.so.4 (0x00007f3c964d7000)
...

```
