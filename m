From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab (and few others) use nix store to keep passwords
Date: Mon, 13 Feb 2017 23:03:19 +0000
Message-ID: <18881.c279552457@nixpkgs.nixlore.dev>
In-Reply-To: <18881@nixpkgs.nixlore.dev>
References: <18881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18881#issuecomment-279552457
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm

> cjdns is actually an example of a service that does not leak lots of
> secrets into the store

cjdns module does write authorizedPasswords and password options into
nix store as world readable plain text.  These are no hashes but actual
passwords.  If somebody gets hold of the password, he gets access to
that network.

> it could easily be extended to also read the list of authorized
> password hashes at run-time as well, if reversing them was considered
> trivial (if you can demonstrate that, please file a bug).

Why do you think that those passwords are hashes?
