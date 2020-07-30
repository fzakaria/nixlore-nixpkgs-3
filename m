From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Thu, 30 Jul 2020 10:47:50 +0000
Message-ID: <84232.c666292988@nixpkgs.nixlore.dev>
In-Reply-To: <84232@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#issuecomment-666292988
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's very interesting. I think if we can confirm that PyQtWebEngine 5.15 only works with Qt 5.15 we might want to revert that PyQtWebEngine update until we have Qt 5.15. I successfully built a qutebrowser with @nrdxp's Qt 5.15 browser and PyQtWebEngine 5.15 and I'm using that right now:

```
[pbb@onyx:~]$ qutebrowser -V
         ______     ,,
    ,.-"`      | ,-` |
  .^           ||    |
 /    ,-*^|    ||    |
;    /    |    ||    ;-*```^*.
;   ;     |    |;,-*`         \
|   |     |  ,-*`    ,-"""\    \
|    \   ,-"`    ,-^`|     \    |
 \    `^^    ,-;|    |     ;    |
  *;     ,-*`  ||    |     /   ;;
    `^^`` |    ||    |   ,^    /
          |    ||    `^^`    ,^
          |  _,"|        _,-"
          -*`   ****"""``

qutebrowser v1.13.1
Git commit:
Backend: QtWebEngine (Chromium 80.0.3987.163)
Qt: 5.15.0
...
PyQt: 5.15.0
...
PyQt5.QtWebEngine: 5.15.0
...
[pbb@onyx:~]$
```
