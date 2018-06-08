From: "dwarfmaster" <dwarfmaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken cmake file with Qt5.10 full
Date: Fri, 08 Jun 2018 17:54:26 +0000
Message-ID: <40706.c395838612@nixpkgs.nixlore.dev>
In-Reply-To: <40706@nixpkgs.nixlore.dev>
References: <40706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40706#issuecomment-395838612
X-GitHub-Login: dwarfmaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I did not find how to fix it due to insufficient Nix knowledge. It seems the errors comes from the fact that when the cmake files are created, they think the plugins are in the qtbase installation, while they are in the qt-full installation. All my tries to change it failed, it has something to do with the ```CMAKE_PLUGIN_DIR``` variable (but I don't know where it comes from).

My (ugly) workaround for now is to develop Qt in a nix-shell using an older version of the nixpkgs. For that I am using the commit 168fbde17a2 (which comes with qt 5.9 and not qt 5.10).
