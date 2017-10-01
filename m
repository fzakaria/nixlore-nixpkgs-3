From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt59.qtbase: fix darwin build so qtdeclarative can build
Date: Sun, 01 Oct 2017 13:44:13 +0000
Message-ID: <29812.c333377600@nixpkgs.nixlore.dev>
In-Reply-To: <29812@nixpkgs.nixlore.dev>
References: <29812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29812#issuecomment-333377600
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of the remaining failures are caused by a chmod now, including a dependency of qtdeclarative.

```
Moving /nix/store/pkw2bp04m7c9xywjwva365glihcwrxqg-qtsvg-5.9.1/lib/qt-5.9/plugins to /nix/store/0zzl2389avjd6nwz8q7cw88xmirhzja4-qtsvg-5.9.1-bin/lib/qt-5.9/plugins
Removing empty /nix/store/pkw2bp04m7c9xywjwva365glihcwrxqg-qtsvg-5.9.1/lib/qt-5.9/ and (possibly) its parents
chmod: changing permissions of '/nix/store/pkw2bp04m7c9xywjwva365glihcwrxqg-qtsvg-5.9.1/lib/cmake/Qt5/Qt5Config.cmake': Operation not permitted
builder for ‘/nix/store/6aq90l300875x6jaimcl9avsz31p1qxz-qtsvg-5.9.1.drv’ failed with exit code 1
```
