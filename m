From: "chris81" <chris81@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken screen locker
Date: Fri, 01 Mar 2019 16:33:37 +0000
Message-ID: <56195.c468725910@nixpkgs.nixlore.dev>
In-Reply-To: <56195@nixpkgs.nixlore.dev>
References: <56195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56195#issuecomment-468725910
X-GitHub-Login: chris81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all,

I got the same issue with the screen locker. Running a watch on the system journal on a second console while triggering a screen lock gives the following in the log

```
Mar 01 17:24:10 nixos xsession[1142]: qt.qpa.xcb: QXcbConnection: XCB error: 3 (BadWindow), sequence: 48468, resource id: 71303173, major code: 18 (ChangeProperty), minor code: 0
Mar 01 17:24:10 nixos xsession[1142]: Initializing  "kcm_mouse" :  "kcminit_mouse"
Mar 01 17:24:10 nixos xsession[1142]: qt.qpa.xcb: QXcbConnection: XCB error: 3 (BadWindow), sequence: 48472, resource id: 69206021, major code: 18 (ChangeProperty), minor code: 0
Mar 01 17:24:17 nixos xsession[1142]: qt.qpa.xcb: QXcbConnection: XCB error: 3 (BadWindow), sequence: 49132, resource id: 58720263, major code: 15 (QueryTree), minor code: 0
Mar 01 17:24:17 nixos xsession[1142]: qt.qpa.xcb: QXcbConnection: XCB error: 3 (BadWindow), sequence: 49208, resource id: 58720295, major code: 18 (ChangeProperty), minor code: 0
Mar 01 17:24:19 nixos xsession[1142]: lock called
Mar 01 17:24:19 nixos xsession[1142]: Lock window Id:  29360135
Mar 01 17:24:19 nixos xsession[1142]: CreateNotify: 29360135
Mar 01 17:24:19 nixos xsession[1142]: CreateNotify: 29360137
Mar 01 17:24:19 nixos xsession[1142]: CreateNotify: 58720260
Mar 01 17:24:19 nixos xsession[1142]: CreateNotify: 58720264
Mar 01 17:24:19 nixos xsession[1142]: CreateNotify: 58720273
Mar 01 17:24:19 nixos xsession[1142]: CreateNotify: 58720275
Mar 01 17:24:19 nixos xsession[1142]: CreateNotify: 58720277
Mar 01 17:24:19 nixos xsession[1142]: MapNotify: 58720275
Mar 01 17:24:19 nixos xsession[1142]: Cannot mix incompatible Qt library (version 0x50b01) with this library (version 0x50b03)
```
The last line seems to be interesting, might be some version conflict in Qt libraries between the screen locker and the rest of Plasma. As I'm quite a newbie to NixOS, i've not found yet in which packages to dig around, but maybe those lines above could give someone else a hint where to dig deeper.
