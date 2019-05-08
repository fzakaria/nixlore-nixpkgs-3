From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Don't order systemd-user-sessions.service after network.target
Date: Wed, 08 May 2019 11:33:10 +0000
Message-ID: <61098.r235005407@nixpkgs.nixlore.dev>
In-Reply-To: <61098@nixpkgs.nixlore.dev>
References: <61098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61098#pullrequestreview-235005407
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm really not in favour of increasing our amount of patches on top of systemd.

Reading up on https://github.com/NixOS/nixpkgs/issues/60900 and https://github.com/NixOS/nixpkgs/pull/44524#issuecomment-410673195:

It seems adding `dhcpcd.service` to `network.target` is wrong, it should be `requiredBy=network-online.target` (only when dhcpcd is enabled globally), and `cloud-init.service` should set `Wants/After=network-online.target`. systemd provides (three) network-specific targets, and we should use them:

> Units that strictly require a configured network connection should pull in network-online.target (via a Wants= type dependency) and order themselves after it. This target unit is intended to pull in a service that delays further execution until the network is sufficiently set up. What precisely this requires is left to the implementation of the network managing service.

As described in https://github.com/NixOS/nixpkgs/pull/44524#issuecomment-410673195, dhcpcd's fork behaviour might become a bit unpredictable in dualstacked configurations. But I hope this won't become too much of an headache, given it only affects defaults (and most people configure their networks somehow), and we'd like to switch over to networkd anyways, which allows much more fine-grade control on when to reach `network-online.target`.
