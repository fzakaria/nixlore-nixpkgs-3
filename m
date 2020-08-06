From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow boot due to dhcpcd (tracking issue)
Date: Thu, 06 Aug 2020 15:07:07 +0000
Message-ID: <60900.c669986351@nixpkgs.nixlore.dev>
In-Reply-To: <60900@nixpkgs.nixlore.dev>
References: <60900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60900#issuecomment-669986351
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NilsIrl @Mic92 

If `multi-user.target` does not pull in `network-online.target`, then you're telling systemd not to bother bringing up the network. I doubt that's what you want.

> However wantedBy should only trigger the target and not wait for it, no?
> I suppose multi-user.target is only marked as done when the online is and the graphical.target requires the multi-user.target.

Correct on both counts :)

The output of `systemd-analyze blame` isn't diagnostic here. It shows the complete time taken to reach `default.target`, but the system can be up and usable minutes before that. Reaching `default.target` means that _all_ desired services are running, not just those that are required to use the machine.

You could try looking at the output of `systemd-analyze critical-chain display-manager.service` and `systemd-analyze critical-chain systemd-user-sessions.service`. But I note that https://github.com/NixOS/nixpkgs/issues/80871 points the finger at `rngd`. Have you already ruled that out?
