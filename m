From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lollypop broken with `Namespace Gtk not available`
Date: Tue, 17 Dec 2019 23:33:50 +0000
Message-ID: <75844.c566797140@nixpkgs.nixlore.dev>
In-Reply-To: <75844@nixpkgs.nixlore.dev>
References: <75844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75844#issuecomment-566797140
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the culprit, added by @worldofpeace, @jtojnar:
```
abe3475df8fd133045cd01fb14e0d7013cecf66e is the first bad commit
commit abe3475df8fd133045cd01fb14e0d7013cecf66e
Author: worldofpeace <worldofpeace@protonmail.ch>
Date:   Tue Dec 10 18:23:57 2019 -0500

    treewide: remove bash snippets in flags

    Co-Authored-By: Jan Tojnar <jtojnar@gmail.com>

 pkgs/applications/audio/lollypop/default.nix       |  6 ++---
 .../graphics/rapid-photo-downloader/default.nix    | 18 ++++++++-------
 pkgs/applications/misc/multibootusb/default.nix    | 24 +++++++++++---------
 pkgs/applications/misc/plover/default.nix          |  7 +++---
 .../networking/browsers/webmacs/default.nix        | 26 ++++++++++++----------
 .../instant-messengers/blink/default.nix           | 12 +++++-----
 pkgs/development/python-modules/spyder/default.nix |  7 +++---
 pkgs/games/anki/default.nix                        | 11 +++++----
 pkgs/games/mnemosyne/default.nix                   | 11 ++++-----
 9 files changed, 68 insertions(+), 54 deletions(-)
```
