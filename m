From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-settings-daemon: fix #14168
Date: Mon, 22 Apr 2019 07:46:18 +0000
Message-ID: <57620.c485354037@nixpkgs.nixlore.dev>
In-Reply-To: <57620@nixpkgs.nixlore.dev>
References: <57620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57620#issuecomment-485354037
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've looked and I don't know why this isn't working.
I locally added `setuid = true;` and `user`, `group` to `root`, and with tests `getuid ()` still returned `1000` for me.

Think something like https://github.com/worldofpeace/nixpkgs/commit/c744359579d4d3e2e705d75b4383673b9347a984 would work?
