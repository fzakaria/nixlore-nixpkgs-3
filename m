From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A mechanism to make configuration assertions about NixOS configurations
Date: Wed, 23 Dec 2015 17:50:43 +0000
Message-ID: <11911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11911
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like a high-level way to make assertions that my system configurations are sensible during evaluation.

For example #11790 could be one form of assertions. I might also want to assert that all of my services have AppArmor profiles enabled, or that my firewall settings are what I expect them to be (given that `.enable` on a service might change them without it being obvious in my configuration), or that all of my services are running with a non-root user (see #11908).

High-level things that would be nice:
- A collection of predicates (functions returning booleans or possibly error messages) that I can run against a module or collection of them, along with a scope to apply them
- A mechanism for telling me specifically what is failing the predicates
- A way of packaging up (and abstracting over) sets of predicates so that we can share and name groups of predicates for common needs
- No way for modules to override these predicates (unlike most NixOS module stuff which can be changed from anywhere)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11911
