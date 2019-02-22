From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: make symlinks in `/etc` relative (except `/etc/static`)
Date: Fri, 22 Feb 2019 18:50:06 +0000
Message-ID: <54980.c466504857@nixpkgs.nixlore.dev>
In-Reply-To: <54980@nixpkgs.nixlore.dev>
References: <54980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54980#issuecomment-466504857
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same warnings here.  Basically the check for `isStatic` is incomplete and doesn't handle things like:

`/etc/plymouth/plugins -> ../static/plymouth/plugins`

Some of this can be fixed but I don't know if there's a great answer for this that doesn't involve manually walking the filesystem or making some assumptions (perhaps enabled by constructing /etc to make this easier?).

Well nevermind, I was puttering late at night so maybe there's a good answer here :).  But I think this should be fixed soon and carefully.  And if this is going to 19.03 resolving these warnings should be a blocker so as to not confuse or mislead users.  It looks like `/etc` is still populated appropriately, but would be good to have some confidence we're not going to nuke user files by misunderstanding their origin or something.
