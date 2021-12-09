From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/auto-upgrade: offer the possibility to define a reboot window during which the system may be automatically rebooted
Date: Thu, 09 Dec 2021 22:13:17 +0000
Message-ID: <77622.c990336457@nixpkgs.nixlore.dev>
In-Reply-To: <77622@nixpkgs.nixlore.dev>
References: <77622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77622#issuecomment-990336457
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, that does make more sense. That does make me think of an alternative approach that could be a bit more deterministic:
- Have a timer which `nixos-rebuild build`'s the system every e.g. hour, and have it detect when there's a change (by comparing `/nix/store` hashes)
- Depending on whether an activation and a reboot is needed:
  - If neither is needed, don't do anything
  - If only an activation is needed, and we're within `system.autoUpgrade.activationWindow` (a new option), do an activation, otherwise don't do anything
  - If only a reboot is needed, and we're within `system.autoUpgrade.rebootWindow`, do a reboot, otherwise don't do anything
  - If both an activation and a reboot is needed:
    - If we're not within `activationWindow`, don't do anything (we can't reboot either, since we need to have the current system be activated first)
    - Otherwise, do an activation
      - If we're also within `rebootWindow`, do a reboot after activation

This would mean that you can control when both activation and reboots can happen, and if the script makes sure to gcroot the system derivation when it first builds it (even if it can't activate/reboot yet), you can be sure that it will do the activation/reboot the next time it can, since everything is built already. How does that sound?

In any case, I don't think this idea conflicts with this PR and can be implemented later.
