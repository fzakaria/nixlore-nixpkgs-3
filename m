From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Sun, 04 Feb 2018 17:01:52 +0000
Message-ID: <34387.c362922008@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-362922008
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most recent failure using the `sage-debug` branch (different `.tex` file this time but at the same stage as the Hydra failure):

[hp3yjphpfdh8p432rb7wmv9szrb9d0-sage-8.1.drv.bz2.log](https://github.com/NixOS/nixpkgs/files/1693033/hp3yjphpfdh8p432rb7wmv9szrb9d0-sage-8.1.drv.bz2.log)

And indeed seems like something strange is happening with mtimes:

```
[giac-1.2.3.47.p0] ./doc/en/casinter.dvi 2018-02-04 15:09:06.0048995480 +0000
[giac-1.2.3.47.p0] ./doc/en/casinter.tex 2018-02-04 15:09:06.2788983550 +0000
```
