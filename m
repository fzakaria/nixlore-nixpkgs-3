From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde5.dolphin: QPixmap problem
Date: Thu, 14 Jan 2016 22:59:21 +0000
Message-ID: <11556.c171808833@nixpkgs.nixlore.dev>
In-Reply-To: <11556@nixpkgs.nixlore.dev>
References: <11556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11556#issuecomment-171808833
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this error

```
kf5.kservice.sycoca: ERROR: KSycoca database corruption!
```

is normal.

The relevant bit is

```
QPixmap::scaled: Pixmap is a null pixmap
```

which indicates that it cannot load the icons. Well, we already knew that! :smiley:

Could you tell me the output of the command `readlink -f /run/current-system/sw/lib/qt5/plugins/iconengines/libqsvgicon.so`?
