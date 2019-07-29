From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx-qt5 fails to build on unstable
Date: Mon, 29 Jul 2019 11:14:26 +0000
Message-ID: <65547.c515949850@nixpkgs.nixlore.dev>
In-Reply-To: <65547@nixpkgs.nixlore.dev>
References: <65547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65547#issuecomment-515949850
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's trying to install into qtbase `/nix/store/wr3hjs0zry8pphrpjwalgfkgbhkjvf61-qtbase-5.12.3-bin`.

Probably should set this
* https://gitlab.com/fcitx/fcitx5-qt/blob/master/qt5/platforminputcontext/CMakeLists.txt#L36

to be within the proper prefix.
