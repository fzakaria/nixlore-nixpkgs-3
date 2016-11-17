From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP fails to build on Debian
Date: Thu, 17 Nov 2016 12:35:03 +0000
Message-ID: <20491.c261235966@nixpkgs.nixlore.dev>
In-Reply-To: <20491@nixpkgs.nixlore.dev>
References: <20491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20491#issuecomment-261235966
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, LDAP_xxx variables are ignored:

This is output by `bash -x ./configure ...`

```
...
+ for i in /usr/local /usr
+ test -f /usr/include/ldap.h
+ LDAP_DIR=/usr
+ LDAP_INCDIR=/usr/include
+ LDAP_LIBDIR=/usr/lib
+ test -z /usr
++ uname
+ test Linux = Linux
+ LDAP_PTHREAD=pthread
+ test -f /usr/lib/liblber.a
+ test -f /usr/lib/liblber.so
...
```

Near https://github.com/php/php-src/blob/2104bea5d756dfa40b605a4a2765a3bc4637a76c/ext/ldap/config.m4#L114
