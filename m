From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing permission error
Date: Tue, 15 Jan 2019 08:29:37 +0000
Message-ID: <53932.c454306773@nixpkgs.nixlore.dev>
In-Reply-To: <53932@nixpkgs.nixlore.dev>
References: <53932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53932#issuecomment-454306773
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can I use an existing user and home directory in the config?

You should. In fact in that example the user `vm` is a normal use with an existing home directory.
Syncthing will setup an ad-hoc user called "syncthing" to run the daemon only if you don't change
the default options.

Anyway if you intend to run syncthing with your user and home you are probably better off
using the user service.


      systemctl --user start syncthing
      systemctl --user enable syncthing
