From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curaLulzbot: 3.6.18 -> 3.6.21
Date: Thu, 26 Sep 2019 03:38:09 +0000
Message-ID: <69442.c535318914@nixpkgs.nixlore.dev>
In-Reply-To: <69442@nixpkgs.nixlore.dev>
References: <69442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69442#issuecomment-535318914
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When built against master, but *not* against release-19.03, we're unable to find QtQuick.Controls (and consequently have some UI elements unable to render once running), even when using `mkDerivationWith` / `wrapQtApp` / etc (and having `qtquickcontrols2` in our `buildInputs`):

```
2019-09-25 22:32:54,855 - WARNING - [(140517336824832)-MainThread] UM.Qt.QtApplication.__onQmlWarning [274]: file:///nix/store/rb83hsh2qfnbp156cljrqrg8lchndh51-cura-lulzbot-3.6.20/share/cura/resources/qml/Sidebar.qml:5:1: module "QtQuick.Controls" version 2.1 is not installed
```

I'm going to call it an evening for now and come back to this later -- but I could see needing to ask @ttuegel for a pointer.
