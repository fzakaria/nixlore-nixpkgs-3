From: "yangm97" <yangm97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_'=C3=A7'_character_does_not_work_anymore_on_"US,_intl.,_wit?= =?utf-8?q?h_dead_keys"_keyboard_layout?=
Date: Sat, 26 Dec 2026 19:09:19 +0000
Message-ID: <239415.c8101020367@nixpkgs.nixlore.dev>
In-Reply-To: <239415@nixpkgs.nixlore.dev>
References: <239415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239415#issuecomment-8101020367
X-GitHub-Login: yangm97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think _something_ has changed, but I am not exactly sure when/what. I've been using NixOS since 2019 or so and if memory serves me right, the config bellow used to be enough to make `´ + c` work everywhere (including in the console):

```
    i18n.defaultLocale = "pt_BR.UTF-8";
    services.xserver.xkbLayout = "us";
    services.xserver.xkbVariant = "intl";
    console.useXkbConfig = true;
```

But right now (NixOS 26.11) the above config leads to:
- `ć` on some applications (such as Brave and Zed Editor)
- `ç` on kde plasma keyboard tester (and other QT applications)
- `´c` on console (though it handles `´ + aeiou` just fine so it is aware of dead keys)

Which is odd, I am not sure why it is working, not working and a different kind of not working all at the same time.
