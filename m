From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Misleading comment in configuration.nix
Date: Wed, 27 May 2020 08:12:07 +0000
Message-ID: <88948.c634502724@nixpkgs.nixlore.dev>
In-Reply-To: <88948@nixpkgs.nixlore.dev>
References: <88948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88948#issuecomment-634502724
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mentioning relevant PR #74138.

tl;dr You should never need to change the version, *unless* the release notes one day tell you to do so, which they normally won't.

---

> stateVersion is used by nixos for state whose default changed throughout different versions, e.g. a database directory now being in /var/db instead of /var/lib/db.
> So there is a switch: dbDir = if stateVersion > 18.03 then /var/db else /var/lib/db.
> 
> Updating this variable would mean that suddenly it thinks the db is in a different place, so it breaks.
> You can update it if you really want it, but then you need to go through the list of changes and manually migrate everything.
> 
> That means moving the database from /var/db to /var/lib/db yourself.
> Just don’t update it, it’s not worth it.
> 
> The only thing it gets you is that the string “17.09” isn’t in your config anymore and potential problems, literally nothing else.

And stateVersion's description:
https://github.com/NixOS/nixpkgs/blob/147aded7df024288a387e1dde290f79f964e41bf/nixos/modules/misc/version.nix#L56-L73
