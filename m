From: "akaWolf" <akaWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Removing qt{4,5}SDK
Date: Wed, 19 Aug 2015 14:45:00 +0000
Message-ID: <9342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9342
X-GitHub-Login: akaWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we have qt{4,5}SDK, that are described in /development/qtcreator.
Well, how can SDK be described in IDE package file?

It was https://github.com/NixOS/nixpkgs/commit/45851fc39abb0172c8c16b66913e22344da8c3fb commit.

qt{4,5}SDK is Qt Creator + qt{4,5}Full.
Anyone can install Qt Creator and refer/install Qt independently.

Qt Creator is a different project, latest versions of which are only can be compiled with Qt > 5.4, which can be used standalone for non-Qt projects.
Now Qt Creator can be builded without developer build of Qt (now no need to use qt5Full for building Qt Creator, qt5 is enough).

From qt54 Qt is now modularized package. It makes impossible to handle in one qtcreator package file both: qt{4,5}SDK, since qt4 is non-modularized.

Based on the foregoing I offer to delete qt{4,5}SDK.

P.S.: If someone need qt{4,5}SDK, I offer to move definition of qt{4,5}SDK to own package file (at least) or just using qtcreator & qt{4,5}[Full] independently.

CC @bbenoist @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9342
