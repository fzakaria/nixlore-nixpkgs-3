From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: disable openFirewall by default
Date: Mon, 22 Mar 2021 06:20:22 +0000
Message-ID: <81490.c803794454@nixpkgs.nixlore.dev>
In-Reply-To: <81490@nixpkgs.nixlore.dev>
References: <81490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81490#issuecomment-803794454
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor of this change! IMO it doesn't make sense to be inconsistent and have only `openFirewall` set to true by default for this service.
SSH is usually the only protocol used to connect to servers on a daily basis so I get why people like to have it enabled per default. But IMHO I would never want a server with a public IP to expose port 22 globally anyway just because of the log noise that would be generated. Especially since `passwordAuthentication` is also true per default.
Closing the SSH port is also often wanted as soon as a device has more than one interface. This includes virtual interfaces like VPN.

I also consider it a good thing when newcomers learn how ports can be opened in the firewall by having to do it. I think the assert statement would do a good job for that purpose. Therefore I personally would like to have the default set to `NULL` as a "compromise" (and not default to `false` for `>=21.05`).
