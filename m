From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add systemd system sleep hook dir
Date: Fri, 05 Dec 2014 18:30:48 +0000
Message-ID: <5162.c65833004@nixpkgs.nixlore.dev>
In-Reply-To: <5162@nixpkgs.nixlore.dev>
References: <5162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5162#issuecomment-65833004
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman see discussion above for details. The conclusion was along those lines: An suitably equivalent interface to system-sleep hooks can be made that is a one-shot service.
We'd lose one detail of the current interface: Differentiation on the type of suspend being resumed from. However, I have yet to find a provider of a system-sleep hook that actually requires this. So presumably that's OK.

I've tried applying the existing `powerManagement.powerUpCommands` configuration. Which builds such a one-shot service. To the upower sleep hook:
- https://github.com/coreyoconnor/nixpkgs/blob/master/nixos/modules/services/hardware/upower.nix#L67

This works equivalently for the upower case. So implementing an equivalent interface to system-sleep hooks using one-shot services should work fine.
