From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brother HL-L2390 prints as if set to A4 when set to letter
Date: Sat, 29 Dec 2018 14:40:03 +0000
Message-ID: <53027.c450497364@nixpkgs.nixlore.dev>
In-Reply-To: <53027@nixpkgs.nixlore.dev>
References: <53027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53027#issuecomment-450497364
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the ppd from what I can see, it's set to print using A4 by default. Try using `lpd -o media=letter -p [printer] [filename]` to see if it makes any difference.

```
       -o media=size
            Sets the page size to size. Most printers support at least the size names "a4", "letter", and "legal".
```
Besides that, tried adjusting the derivation to fix `BR_PRT_PATH` substitution in case that makes any difference, https://pastebin.com/raw/7WufVyR4.
