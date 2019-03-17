From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Preserving gpg-agent between user and sudo invocations
Date: Sun, 17 Mar 2019 06:20:45 +0000
Message-ID: <57779.c473620499@nixpkgs.nixlore.dev>
In-Reply-To: <57779@nixpkgs.nixlore.dev>
References: <57779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57779#issuecomment-473620499
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related issues:

* https://github.com/NixOS/nixpkgs/issues/29331
* https://github.com/NixOS/nixpkgs/issues/35464

Also another thing to mention is that running: `sudo -i` or `sudo -s` will automatically start a gpg-agent for root. So as soon as you `sudo` you'll get a root gpg-agent and a user-local gpg-agent. It is ok for each user to have its own gpg-agent, and this is expected.

However this gpg-agent is not managed by systemd, instead it's a normal gpg-agent that runs sockets at `/root/.gnupg`. I'm wondering if `programs.gnupg.agent.enable = true;` is meant to start gnupg managed by systemd for users, why is this not being done for the root user as well. Therefore there would be a `/run/users/0/gnupg` directory.

I think the ideal behaviour would be:

* `sudo -i` uses `/run/users/0/gnupg` - managed by systemd user services (not sure if this feasible as root user is special)
* `sudo -s` uses `/run/users/0/gnupg` - managed by systemd user services (not sure if this feasible as root user is special)
* `sudo -E` should use `/run/users/UID/gnupg` where UID is the user that launched sudo

Then no matter what we do, we should just 1 gpg-agent for every user including root user. And the ability for sudoers to use gpg while in sudo mode that utilises their own personal gpg-agent instead of the root user's gpg-agent, determined by a switch like `-E` option.

The tty ownership problem and pinentry is another problem.

---

It does seem possible to have root user with its own slice of user services including gpg-agent as demonstrated here: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=852697

Part of the solution to this problem is really for NixOS to start user services for the root as well.
