From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-workspace: plasmashell crashing at display layout change or resume
Date: Sat, 22 Feb 2020 00:40:30 +0000
Message-ID: <80581.c589894443@nixpkgs.nixlore.dev>
In-Reply-To: <80581@nixpkgs.nixlore.dev>
References: <80581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80581#issuecomment-589894443
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another crash, this time more correlated to VLC switching to fullscreen.

I'm continuing to collect logs here until I manage to change to the 20.03 beta and having figured out whether these issues are fixed in newer plasma.

```
file:///nix/store/2jn24abf614jnrqh2744jhmsc5kh64vl-plasma-desktop-5.16.5/share/plasma/plasmoids/org.kde.plasma.taskmanager/contents/ui/Task.qml:347: Unable to assign [undefined] to int
file:///nix/store/2jn24abf614jnrqh2744jhmsc5kh64vl-plasma-desktop-5.16.5/share/plasma/plasmoids/org.kde.plasma.taskmanager/contents/ui/Task.qml:375: TypeError: Type error
QQuickItem::stackAfter: Cannot stack StatusNotifierItem_QMLTYPE_339(0x7f65e039e740, parent=0x3ca5ec0, geometry=0,0 0x0) after StatusNotifierItem_QMLTYPE_339(0x5983740), which must be a sibling
KCrash: Attempting to start /nix/store/mxhd4fsbp2z52fajsvp0k21bsm98qwqq-plasma-workspace-5.16.5/bin/.plasmashell-wrapped from kdeinit
sock_file=/run/user/1000/kdeinit5__0
KCrash: Application '.plasmashell-wrapped' crashing...
```
