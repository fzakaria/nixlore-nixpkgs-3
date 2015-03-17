From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add packages for a number of fonts.
Date: Tue, 17 Mar 2015 22:31:29 +0000
Message-ID: <6793.c82625458@nixpkgs.nixlore.dev>
In-Reply-To: <6793@nixpkgs.nixlore.dev>
References: <6793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6793#issuecomment-82625458
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed about having either all fonts under the fonts attribute or none. For this I have no preference one way or another, I mainly liked having fonts somewhat more easily discoverable.

An additional complication about the fonts config is that you may or may not want to have a particular configuration enabled. For example, if you already have the Microsoft core fonts installed then you may not want to have "Comic Relief" install itself as an alias for "Comic Sans". The way, for example, Debian solves this is to have the font package install its configuration file into `/etc/fonts/conf.avail/` and symlink to it from `/etc/fonts/conf.d/`. If you then don't want a particular configuration enabled you remove the corresponding symlink from `/etc/fonts/conf.d/`.
