From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Don't order systemd-user-sessions.service after network.target
Date: Wed, 08 May 2019 17:47:38 +0000
Message-ID: <61098.c490583917@nixpkgs.nixlore.dev>
In-Reply-To: <61098@nixpkgs.nixlore.dev>
References: <61098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61098#issuecomment-490583917
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm really not in favour of increasing our amount of patches on top of systemd.

Hah, yes, I see what you mean. Though unless I'm missing something, the existing ones are Debian's patches, not ours. Running `patchPhase` against `systemd/master`, it appears that most of them are outdated, so should this be a concern going forward?

(Actually, I don't understand this at all. If we are maintaining our own branches of systemd, why are we pulling patches from other people??)

> Reading up on #60900 and [#44524 (comment)](https://github.com/NixOS/nixpkgs/pull/44524#issuecomment-410673195):
> 
> It seems adding `dhcpcd.service` to `network.target` is wrong, it should be `requiredBy=network-online.target`

Agreed, for sure! However...

I would like to clarify that this change is not merely a workaround for a bad interaction with `dhcpcd`. **The upstream config is a bug**, regardless of whether it takes 30 seconds or 30 milliseconds to reach `network.target`, because user logins shouldn't have to wait for network adapters. It's semantically wrong, and I intend to file an issue upstream also :)
