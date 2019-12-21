From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/sshd: disable openFirewall by default
Date: Sat, 21 Dec 2019 00:39:14 +0000
Message-ID: <75454.c568134827@nixpkgs.nixlore.dev>
In-Reply-To: <75454@nixpkgs.nixlore.dev>
References: <75454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75454#issuecomment-568134827
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: - As already stated we had these discussions in the past and we are (AFAIK) fine with having an open tcp/22 port for UX reasons.

> I'm concerned about this because some NixOS systems may be unknowingly relying on the default setting (true) to open the SSH port on the firewall. Personally, I didn't even know this option existed.

Understandable. But I'd rather vote for adding either a warning (if only the default value is set) or to mention this in the manual at a more "prominent" position.

> Without it, it would be too easy for a user to lock himself out of a machine. Especially on a server machine deployed "in the cloud" with no other access to it (no recovery console or remote management).

Full ack! I already found several corner cases that caused me to lock myself out of a remote NixOS. By disabling an open `sshd` by default we mainly add another possibility where users might lock themselves out their machines and a recovery from that is usually pretty painful.

> What about removing the default setting altogether. Wouldn't that cause a build-time failure, forcing the system admin to explicitly set it to true or false?

In case there are more folks in favor of dropping that default, I'd be fine with this solution.
