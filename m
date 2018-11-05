From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome tweak tool doesn't allow for installing shell extensions
Date: Mon, 05 Nov 2018 17:03:45 +0000
Message-ID: <49759.c435952752@nixpkgs.nixlore.dev>
In-Reply-To: <49759@nixpkgs.nixlore.dev>
References: <49759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49759#issuecomment-435952752
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't recall seeing within gnome tweak tool the ability to install extensions... Only configure already installed. I only know of installing via https://extensions.gnome.org/ . Perhaps it was removed from gnome tweak in favor of the web one?

There is a bug related to https://extensions.gnome.org/ : The gnome native messaging app is not working. There is a workaround for that issue. Which, once applied, enables extensions to be installed. 

See

* https://unix.stackexchange.com/questions/437248/how-can-i-install-gnome-shell-extensions-from-extensions-gnome-org-through-firef

The workaround for that is specifically:

1. determine the location of the the manifest `org.gnome.chrome_gnome_shell.json` 
2. place under `~/.mozilla/native-messaging-hosts/`

See also #26981 which added support. This support did originally work. Something changed with how the messaging app is referenced by firefox since then.
