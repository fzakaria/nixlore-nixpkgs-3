From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers-restart_networking test fails
Date: Sun, 23 Sep 2018 15:57:42 +0000
Message-ID: <47210.c423826534@nixpkgs.nixlore.dev>
In-Reply-To: <47210@nixpkgs.nixlore.dev>
References: <47210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47210#issuecomment-423826534
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what happens in terms of systemd units:

1. `switch-to-configuration` restarts `network-addresses-br0.service` (makes sense)
2. stop `network-addresses-br0.service` -> stop `network-setup.service` due to the `partOf` relationship introduced in 07e0c0e0a2f237639600f2a0d62f6eac748b1e6e.
3. stop `network-setup.service` -> stop `br0-netdev.service` due to a (correct) dependency.
4. stopping `br0-netdev.service` removes the `br0` interface despite the container veth is still associated with it.
