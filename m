From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-users-groups.pl is broken when running NixOS tests interactively
Date: Tue, 24 Sep 2019 16:38:49 +0000
Message-ID: <69365.c534642331@nixpkgs.nixlore.dev>
In-Reply-To: <69365@nixpkgs.nixlore.dev>
References: <69365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69365#issuecomment-534642331
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be the same issue as https://github.com/NixOS/nixpkgs/issues/26788 . Where are these files supposed to come from? I would assume `/var/lib/nixos/uid-map` doesn't exist when you first start up a Nixos test vm... so why is there nul-bytes inside that file?
