From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken cmake file with Qt5.10 full
Date: Sun, 21 Oct 2018 13:14:39 +0000
Message-ID: <40706.c431667842@nixpkgs.nixlore.dev>
In-Reply-To: <40706@nixpkgs.nixlore.dev>
References: <40706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40706#issuecomment-431667842
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `_populate_Gui_plugin_properties` macro is supposed to be internal to `Qt5Gui`. `qtimageformats` should be generating its own CMake modules, not "borrowing" macros from another submodule. Qt probably gets away with this in most distributions because having a "split" Qt build is uncommon, and installing into different prefixes is even more uncommon. The possible solutions for this, on the Nixpkgs side, are:
1. Provide a correct CMake module for `qtimageformats`, or
2. Bundle `qtimageformats` with `qtbase`.
