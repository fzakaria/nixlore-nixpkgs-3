From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: set service directory and refactor module
Date: Fri, 31 May 2019 13:55:52 +0000
Message-ID: <62153.c497717704@nixpkgs.nixlore.dev>
In-Reply-To: <62153@nixpkgs.nixlore.dev>
References: <62153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62153#issuecomment-497717704
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that the uid could (would) be something else on another system which isn't great.

The avahi service does not manage any persistent state so it shouldn't really matter. Why are different uids a problem?

> ideally use DynamicUser = true; if supported to have systemd handle it for us.

Avahi drops the privileges itself to a user with a username that is compiled in. It has to be run as root and the user has to exist.

Avahi does support running as non-root but the code still expects the hardcoded username to exist. That's why we can't switch to `DynamicUser`. Fixing avahi is out of scope for this PR though.

> a. avahi upstream provides a systemd unit file - we don't need our own service def (except for the activation)

The upstream systemd service unit is pretty basic and in that case I actually prefer defining the whole service in the NixOS module. When avahi will eventually support DynamicUser or other systemd shenanigans we have to touch our service definition anyway.
