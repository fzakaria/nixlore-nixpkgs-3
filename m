From: "utsl42" <utsl42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: use systemd tmpfiles instead of preStart
Date: Sun, 26 Jan 2020 21:31:27 +0000
Message-ID: <78419.c578545437@nixpkgs.nixlore.dev>
In-Reply-To: <78419@nixpkgs.nixlore.dev>
References: <78419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78419#issuecomment-578545437
X-GitHub-Login: utsl42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is anything ever written to `${stateDir}/webapp`? Maybe we should make the permissions on that `0500` to ensure it remains pure? 🤔 if that would work...
> 
> What do you think about that?

I really don't know if anything is written there. My guess is no, but given that I'm brand new to NixOS, I figured I'd try a minimal change. ;)

I'm more concerned that it seems that upgrading unifi will redo the symlink (which is good), but not restart the systemd unit, leaving it in a state where the old backend is running, but with upgraded html.

But at least this change makes it so it will start up. I don't know how much of a pain it is, but given that this is broken for new installs of unifi, I'd favor backporting to 19.09.
