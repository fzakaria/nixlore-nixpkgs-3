From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Sun, 09 Dec 2018 13:15:21 +0000
Message-ID: <48637.c445537477@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-445537477
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding issue 3.: I'm able to connect to a unprotected Wifi (Freifunk), but not to one with password. Wired connection works.

Sounds like https://github.com/NixOS/nixpkgs/issues/38967, which is supposed to be fixed.

> I actually don't remember how this works in gnome or elementary. Last time I checked it would be unlocked on login because it was the users password.

In GNOME, GDM pam module (IIRC) tries to unlock the default keyring with the login password. If the keyring password is different, it needs to be unlocked manually.

> Currently gnome and elementary are conditioning this upon `services.printing.enable`.
I'm not sure why it isn't default in gnome either. @jtojnar Any comments?

I think that is because printers are quite rare nowadays.
