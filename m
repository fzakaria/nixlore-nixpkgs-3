From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vollkorn: init at 4.105
Date: Fri, 03 Apr 2020 19:12:16 +0000
Message-ID: <83028.r387515294@nixpkgs.nixlore.dev>
In-Reply-To: <83028@nixpkgs.nixlore.dev>
References: <83028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83028#pullrequestreview-387515294
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Oh, I just noticed something:

```
$ ls share/doc/vollkorn-4.105/ -a
.  ..  ._Fontlog.txt  Fontlog.txt  ._OFL-FAQ.txt  OFL-FAQ.txt  OFL.txt
```
I don't think we want `._Fontlog.txt` and `._OFL-FAQ.txt`:
```
$ file -s share/doc/vollkorn-4.105/._*
share/doc/vollkorn-4.105/._Fontlog.txt: AppleDouble encoded Macintosh file
share/doc/vollkorn-4.105/._OFL-FAQ.txt: AppleDouble encoded Macintosh file
```
Bonus points for reporting upstream, I doubt they should be in the release .zip :)
