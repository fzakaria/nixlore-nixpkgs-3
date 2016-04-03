From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs run via systemd [user] services see substantially different environment
Date: Sun, 03 Apr 2016 11:10:48 +0000
Message-ID: <7329.c204941978@nixpkgs.nixlore.dev>
In-Reply-To: <7329@nixpkgs.nixlore.dev>
References: <7329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7329#issuecomment-204941978
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem affects more than just systemd units. For example, mosh—non-shell mosh logins (not "non-interactive", which don't really exist; I mean what you get if you specify a command) don't see the same path, and so by and large don't work.

Setting the user path shouldn't depend on starting an interactive shell, or in fact starting any shell at all. I think the best place to set PATH and other relevant variables would be through PAM, but I'm not sure that would fix the systemd problem, or how convenient it would be in Nix' context. Not too familiar with this area, sorry.
