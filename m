From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kde5 fails on 15.09
Date: Sat, 29 Aug 2015 12:28:56 +0000
Message-ID: <9522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9522
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problematic version: 15.09.20.ca93c25
Last good version: 15.08pre67375.f423ba3.

Issue happens when: starting kde5 through SDDM.

After logging in, a black screen with the mouse pointer is shown instead of the loading animation. After some waiting the KDE error messages are starting to show-up, they are listing Plasma and krunner.
The wallpaper shows up, keyboard has no affect on KDE, the mouse is active but mostly none-functional. After about a minute the wallpaper will turn black.

The issue manifests both on my normal user and on a new user with a clean home folder.

The following error showed up while loading kde:

```
[  222.731902] QXcbEventReader[1618]: segfault at 7fd3470a0219 ip 00007fd3470a0219 sp 00007fd339da8e60 error 14
[  246.050729] krunner[1740]: segfault at 18 ip 00007f476289d37a sp 00007fff61539cc0 error 4 in libqquicklayoutsplugin.so[7f476288f000+18000]
[  302.401346] kactivitymanage[1622]: segfault at 7fbac685ac90 ip 00007fbaac1bd3c1 sp 00007ffd5b3cc488 error 4 in libQt5Sql.so.5.4.2[7fbaac1a9000+3e000]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9522
