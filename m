From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter: init at 2.80
Date: Mon, 17 Jul 2017 11:29:27 +0000
Message-ID: <27031.c315730189@nixpkgs.nixlore.dev>
In-Reply-To: <27031@nixpkgs.nixlore.dev>
References: <27031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27031#issuecomment-315730189
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What it reads from `lib/bjlib` are not `.so` files, but some kind of ancillary data files that (I guess) contain information about the printers it supports:

```
$ file /var/lib/cups/path/lib/bjlib/*
/var/lib/cups/path/lib/bjlib/cifip3500.conf:  ASCII text
/var/lib/cups/path/lib/bjlib/cifip4500.conf:  ASCII text
/var/lib/cups/path/lib/bjlib/cifmp140.conf:   ASCII text
/var/lib/cups/path/lib/bjlib/cifmp210.conf:   ASCII text
/var/lib/cups/path/lib/bjlib/cifmp520.conf:   ASCII text
/var/lib/cups/path/lib/bjlib/cifmp610.conf:   ASCII text
/var/lib/cups/path/lib/bjlib/cnb_3150.tbl:    TrueType font data
/var/lib/cups/path/lib/bjlib/cnb_3160.tbl:    TrueType font data
/var/lib/cups/path/lib/bjlib/cnb_3190.tbl:    TrueType font data
/var/lib/cups/path/lib/bjlib/cnb_3260.tbl:    TrueType font data
/var/lib/cups/path/lib/bjlib/cnb_3270.tbl:    TrueType font data
/var/lib/cups/path/lib/bjlib/cnb_3280.tbl:    TrueType font data
/var/lib/cups/path/lib/bjlib/cnbpname315.tbl: TrueType font data
/var/lib/cups/path/lib/bjlib/cnbpname316.tbl: TrueType font data
/var/lib/cups/path/lib/bjlib/cnbpname319.tbl: TrueType font data
/var/lib/cups/path/lib/bjlib/cnbpname326.tbl: TrueType font data
/var/lib/cups/path/lib/bjlib/cnbpname327.tbl: TrueType font data
/var/lib/cups/path/lib/bjlib/cnbpname328.tbl: TrueType font data
```

(I don't think those `.tbl` files are actually fonts, I think they're some kind of proprietary format.)
