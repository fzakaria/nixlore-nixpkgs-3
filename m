From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_ssh_agent_auth allowing users to define own ssh pubkey
Date: Fri, 29 Dec 2023 23:08:24 +0000
Message-ID: <31611.c1872383895@nixpkgs.nixlore.dev>
In-Reply-To: <31611@nixpkgs.nixlore.dev>
References: <31611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31611#issuecomment-1872383895
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO it's a big downside that a normal user can't determine which ssh key should be used to connect to its account.

Sort of?  `pam_ssh_agent_auth(8)` presupposes there *is* some trusted source-of-truth for the user's SSH keys, which cannot be altered by a (malicious) process running as the user, otherwise the security model does not make sense at all.

However, it's possible to have both self-service `authorized_keys` management *and* securely use `pam_ssh_agent_auth`, with something allowing users to edit their `authorized_keys` if they prove control of a currently-accepted key.

~~There's a standardized way to do that, [RFC 4819] “Secure Shell Public Key Subsystem,” and [at least one](https://github.com/grawity/ssh-publickeyd) FOSS implementation... but I've never used or reviewed `ssh-publickeyd`, so don't take this for an endorsement.~~
Sorry, apparently OpenSSH doesn't support privileged subsystems, so it would have to be either a specialized SSH server (say, listening on port 2222 and providing only the `authorized_keys` management interface) or some privileged helper which pokes the `ssh-agent` to check the user does control a currently-trusted key (possibly by using `pam_ssh_agent_auth` or such)

[RFC 4819]: https://datatracker.ietf.org/doc/html/rfc4819
