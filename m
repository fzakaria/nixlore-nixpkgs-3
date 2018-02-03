From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Sat, 03 Feb 2018 23:04:31 +0000
Message-ID: <34387.c362863201@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-362863201
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like unpacking is setting the modified timestamp, and as far as I know make uses that to determine wether to rebuild something or not:

```
[giac-1.2.3.47.p0] ./doc/en/cascmd_en.tex 2018-02-03 21:51:27.6741589580 +0000
[giac-1.2.3.47.p0] ./doc/en/cascmd_en.dvi 2018-02-03 21:51:28.6191604780 +0000
```

So for me the `dvi` file is newer than the `tex` file, therefore make doesn't rebuild it. For you its probably the opposite.

But that seems like it should be random -- depending on the order in which the files are unpacked. But it consistently works for me and some others here. Why could that be?
