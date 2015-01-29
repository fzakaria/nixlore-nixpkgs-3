From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new package: nfd
Date: Thu, 29 Jan 2015 00:35:29 +0000
Message-ID: <4954.c71947043@nixpkgs.nixlore.dev>
In-Reply-To: <4954@nixpkgs.nixlore.dev>
References: <4954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4954#issuecomment-71947043
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay the sysconfigdir is `$out/etc/ndn`.
I need to `cp $out/etc/ndn/ndn.conf.sample /etc/ndn/ndn.conf` as per this example: http://named-data.net/doc/NFD/current/INSTALL.html#general
Then set 

```
./waf configure \
+ --boost-includes=${boost.dev}/include \
+ --boost-libs=${boost.lib}/lib \
+ --with-libpcap=${libpcap} \
+ --sysconfdir=/etc/ndn \
+ --prefix=$out
```

I do not have permission to create the `/etc/ndn` folder. 

Please advise.
