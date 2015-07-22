From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Designing a port-knocking NixOS module
Date: Wed, 22 Jul 2015 02:16:51 +0000
Message-ID: <8938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8938
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently packaged [knockknock](http://www.thoughtcrime.org/software/knockknock/), a super-simple Python port-knocking daemon. I'm now trying to decide how best to write a NixOS service for it, and am looking for input from more experienced module writers.

The basic idea is that it makes your system look like ports are closed, unless you send specially (cryptographically) crafted SYN packets to predetermined ports. Ignoring the question of how to allocate those ports for now, I'm wondering how to handle the firewall interactions.

I'm thinking, potentially, of having something like `networking.portknocking.enable = true`, and having it barf if you've explicitly set any `networking.firewall.allowedTCP*` rules. That feels somewhat unfriendly to other modules, but I also don't want users accidentally leaving firewall ports open when enabling port knocking is a pretty explicit statement that such a thing is not intended.

Does anyone have better ideas for how to handle mutually exclusive concepts in NixOS modules like this one?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8938
