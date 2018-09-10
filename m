From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos: add environment.gnome3.enableExtensions
Date: Mon, 10 Sep 2018 07:01:17 +0000
Message-ID: <46433.c419809066@nixpkgs.nixlore.dev>
In-Reply-To: <46433@nixpkgs.nixlore.dev>
References: <46433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46433#issuecomment-419809066
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dconf settings are stored per user (under `~/.config/dconf`), so it would be hard to enforce fully I think.

But something like running `dconf reset /org/gnome/shell/enabled-extensions` as the user on startup might work OK though?
