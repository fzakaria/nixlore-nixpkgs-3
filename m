From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Unified PAM settings for different display managers
Date: Sun, 15 Jan 2017 16:49:12 +0000
Message-ID: <17044.c272707308@nixpkgs.nixlore.dev>
In-Reply-To: <17044@nixpkgs.nixlore.dev>
References: <17044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17044#issuecomment-272707308
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to support this proposal. 

Some open questions:
* use `submodule`/`include` or `makePAMmodule` with modifications?
* what about display manager specific PAM modules such as gnome_keyring?
* what if a user wants to use a non-standard DM/DE combination, such as GDM+KDE? 
* what if a user wants to use gnome_keyring (or equivalent) with another DE than GNOME?

These questions affect a possible implementation. Ideally, the choice of DM, DE and specific PAM modules should be completely decoupled. E.g. if a I wanted to use `secret-tool` on the Linux console (Alt+F?) to access my GNOME keyring passwords, this should still work without having to use GDM.
