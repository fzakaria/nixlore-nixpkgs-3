From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use nix-env from regular user
Date: Fri, 29 Jan 2016 11:19:50 +0000
Message-ID: <12399.c176699393@nixpkgs.nixlore.dev>
In-Reply-To: <12399@nixpkgs.nixlore.dev>
References: <12399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12399#issuecomment-176699393
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't the purpose of the configuration in `/etc/profile` to make Nix function through the daemon regardless of what user account is being used? Given that, it makes no sense to make it depend on _how_ the user account is accessed.

If NixOS is to provide a consistent user experience, then the following two scenarios should both work correctly out of the box:
1. Log in directly to a user (whether over SSH or on a local terminal)
2. Log in to another user, and `su` to the target user

Right now, only scenario 1 is supported. What technical reason is there not to make scenario 2 behave the same, especially given that this is a fairly common pattern on multi-user systems?

And yes, it absolutely has to do with it using a login shell - `/etc/profile` is only executed for login shells. It even says so in the file itself. For non-login shells,`/etc/bashrc` is run (which also exists, but does not set `NIX_REMOTE`).

In short: "the environment isn't set up properly" should not be my problem as an end user. It's not transparent to me how or why it works in one case but not the other, so why would I (or any other end user) be expected to fix it? This is something that needs to work out of the box to make NixOS' abstraction hold up.
