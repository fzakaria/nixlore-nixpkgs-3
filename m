From: "skyvine" <skyvine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt Creator can't locate Qt libraries
Date: Wed, 08 Mar 2017 20:39:09 +0000
Message-ID: <23562.c285161873@nixpkgs.nixlore.dev>
In-Reply-To: <23562@nixpkgs.nixlore.dev>
References: <23562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23562#issuecomment-285161873
X-GitHub-Login: skyvine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that you wouldn't want to make the paths to Qt globally available, because if I'm compiling some random project from my terminal I don't want to be searching the directories of all of Qt's dependencies. However, I would expect that when the QtCreator process is launched it has all of it's dependencies added, since that is required for the program to successfully execute basic functionality. Qt is a dependency of QtCreator just like Clang is, and QtCreator has no problem locating the Clang package to compile my code.

If you need to handle having different versions of Qt installed then the qtcreator package should have an option to specify the version of Qt that it relies on. This way, if the problem is that multiple users want different version they can all get what they want/expect by simply launching QtCreator with no extra effort required. If the problem is that an individual desires different versions of QtCreator then they simply need to install multiple versions of the package, and sort out the namespace collision by specifying alternate names for additional versions.

For now, I guess I'll just alias `qtcreator` to `nix-shell -p qtcreator -p qt5.full` so that I can use the package.
