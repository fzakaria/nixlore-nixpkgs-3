From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix version is not compatible cross linux os
Date: Mon, 23 Jul 2018 07:01:25 +0000
Message-ID: <43798.c406959620@nixpkgs.nixlore.dev>
In-Reply-To: <43798@nixpkgs.nixlore.dev>
References: <43798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43798#issuecomment-406959620
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it didn't work. it seems my linux kernel is too old.
```shell
[op@cms ~] uname -a
Linux cms 2.6.32-431.el6.x86_64 #1 SMP Sun Nov 10 22:19:54 EST 2013 x86_64 x86_64 x86_64 GNU/Linux
[op@cms ~] unset LD_PRELOAD
[op@cms ~] unset LD_LIBRARY_PATH
[op@cms ~] /nix/store/vjly36mdg7gn0hr08mwim37iz8l8khrm-proxychains-4.2.0/bin/proxychains4  curl www.baidu.com
[proxychains] config file found: /home/op/.proxychains/proxychains.conf
[proxychains] preloading /nix/store/vjly36mdg7gn0hr08mwim37iz8l8khrm-proxychains-4.2.0/lib/libproxychains4.so
curl: /lib64/libc.so.6: version `GLIBC_2.14' not found (required by /nix/store/vjly36mdg7gn0hr08mwim37iz8l8khrm-proxychains-4.2.0/lib/libproxychains4.so)

```
