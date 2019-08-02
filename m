From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running `nixos-rebuild switch` twice can produce different results due to dependence on current system state
Date: Fri, 02 Aug 2019 16:07:06 +0000
Message-ID: <65803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65803
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Quoting from the [NixOS homepage](https://nixos.org/nixos/)

> NixOS has a completely declarative approach to configuration management: you write a specification of the desired configuration of your system in NixOS’s modular language, and NixOS takes care of making it happen.

The problem is that the system/environment in which `nixos-rebuild` is run can have a huge effect on the result. This is especially noticeable when setting Nix configuration options such as the `nixPath`. The first `nixos-rebuild` will use the existing `/etc/nix/nix.conf`. If the build + switch results in changes to `/etc/nix/nix.conf`, then the next `nixos-rebuild` will potentially produce a completely different result.

I am wondering whether:
1. Is it possible to detect changes to the configuration which could affect the output in this way?
2. Is it possible to avoid the issue by e.g. first building things like `/etc/nix/nix.conf`, then using  them in subsequent stages instead of the current generation's.
3. I think that it's converging (hopefully) on some sort of 'fixed point'? However, is it guaranteed to converge, or is there enough freedom that it might flip-flop between two states or diverge?

**To Reproduce**
As an example, on a fresh system set to use a channel:
1. Edit `/etc/nixos/configuration.nix` to set `nix.nixPath` to include something like `nixpkgs=/path/to/local/nixpkgs`
2. Run `nixos-rebuild`: It will rebuild everything using the channel
3. Run `nixos-rebuild` again: It will rebuild everything using the local nixpkgs in `/path/to/local/nixpkgs`

Note that I am aware that you can override various nix options on the command line or by setting environment variables. What I am interested in, is whether we can get closer to the idea of a simple "define the system" -> "realise the system".

**Expected behavior**
It would be nice to be able to define your system configuration, run nixos-rebuild once, and be fairly sure that the result was what you defined.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65803
