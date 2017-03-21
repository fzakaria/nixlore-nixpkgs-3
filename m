From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Handle "eager NixOS options" differently
Date: Tue, 21 Mar 2017 13:48:15 +0000
Message-ID: <24167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24167
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a class of NixOS options that can affect how it processes the rest of your config, and I'm wondering if we should process those differently and have a generic mechanism for doing so.

The oldest example of a ticket asking for this was me in https://github.com/NixOS/nixpkgs/issues/6830.

Thinking more about this though, there are several other parameters that can affect how a system configuration build works that seem worth "prioritizing" somehow: DNS configuration, some basic networking configuration, some nix.conf changes (e.g., binary cache URLs, keys, possibly sandbox status), and probably a few others.

Without that prioritization, we're forced to do a sort of semi-imperative step of first `nixos-rebuild switch`-ing to a config that changes nothing but those settings, and then actually `switch`-ing into the config we want.

Not sure about the specific mechanism yet, but it seems desirable from a user expectations standpoint at least. Any thoughts?

Edit: a potential implementation strategy here would be to have a "pre-activation script" that certain modules set in their config, and `nixos-rebuild switch` makes sure to run that before it runs anything else. We'd have to evaluate that separately from the main build target, but I think it could be made to work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24167
