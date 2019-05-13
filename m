From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: fix musl cross compilation
Date: Mon, 13 May 2019 02:08:58 +0000
Message-ID: <61250.c491653080@nixpkgs.nixlore.dev>
In-Reply-To: <61250@nixpkgs.nixlore.dev>
References: <61250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61250#issuecomment-491653080
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started debugging a bit:

In `coreutils`'s `debug_strfdatetime` the passed-in `struct tm const *tm` is different between musl and glibc.

Printing:

```c
  fprintf(stderr, "tm_hour = %d\n", tm->tm_hour);
  fprintf(stderr, "tm_isdst = %d\n", tm->tm_isdst);
```

glibc:

```
date: error: invalid date/time value:
n = 100
m = 27
pc = 0x7ffc2239bb70
pc->zones_seen = 0
tm_hour = 2
tm_isdst = -1
date:     user provided time: '(Y-M-D) 2006-04-02 02:30:00'
n = 100
m = 27
pc = 0x7ffc2239bb70
pc->zones_seen = 0
tm_hour = 3
tm_isdst = 1
date:        normalized time: '(Y-M-D) 2006-04-02 03:30:00'
```

musl:

```
date: error: invalid date/time value:
n = 100
m = 27
pc = 0x7fff2808a0b0
pc->zones_seen = 0
tm_hour = 2
tm_isdst = -1
date:     user provided time: '(Y-M-D) 2006-04-02 02:30:00'
n = 100
m = 27
pc = 0x7fff2808a0b0
pc->zones_seen = 0
tm_hour = 1
tm_isdst = 0
date:        normalized time: '(Y-M-D) 2006-04-02 01:30:00'
```

`tm_hour = 1` instead of `3`, and `tm_isdst = -1` insteead of `0`.
