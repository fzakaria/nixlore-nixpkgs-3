From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: konsole is slow to start, stats too many icons
Date: Thu, 29 Aug 2019 16:49:00 +0000
Message-ID: <67691.c526270097@nixpkgs.nixlore.dev>
In-Reply-To: <67691@nixpkgs.nixlore.dev>
References: <67691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67691#issuecomment-526270097
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be from XDG_DATA_DIRS or XCURSOR_PATH values? Maybe try messing with those to see if it changes things. My values on KDE are smaller though:

```
$ strace konsole 2>&1 | grep /share/icons/ | wc -l
1896
```
