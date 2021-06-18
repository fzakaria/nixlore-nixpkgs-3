From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pinning nixpkgs in configuration.nix?
Date: Fri, 18 Jun 2021 17:18:08 +0000
Message-ID: <62832.c864176161@nixpkgs.nixlore.dev>
In-Reply-To: <62832@nixpkgs.nixlore.dev>
References: <62832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62832#issuecomment-864176161
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When it's just a hypothetical example, can the issue be reopened until a solution is implemented?

I am reopening this issue because this question continues to be asked by new NixOS users.

**Acceptance criteria to close:**

* [ ] The [NixOS manual](https://nixos.org/manual/nixos/stable/) describes sensible methods how to pin nixpkgs.
  * Currently, searching `pin` does not even produce any related results.
  * It only mentiones the `-I` approach in a side note of [_"Getting the Sources"_](https://nixos.org/manual/nixos/stable/#sec-getting-sources) (_"If you want to rebuild your system using your (modified) sources"_), but does not give recommendation of how to then udpated those sources or that this can be a sensible way to pin your system.
* [ ] It is made very clear whether nixpkgs can be pinned from `configuration.nix` without drawbacks mentioned in this issue, such as having to `nixos-rebuild` twice (`nix.nixPath`), or some subcommands of `nixos-rebuild` failing to work, and without having to resort to currently-experimental features that you cannot get with current NixOS default configuration (such as flakes).
* [ ] The manual explains that `configuration.nix` is included by nixpkgs, not the other way around, which many NixOS users don't know for a while, and which is the reason why you cannot easily override nixpkgs from `configuration.nix`.

---

Current methods that I personally know work, which should be documented with pros and cons in the manual:

* `-I` flag with git checkout of nixpkgs at `/etc/nixos/nixpkgs`, and running
  ```sh
  sudo nixos-rebuild -I nixpkgs=/etc/nixos/nixpkgs switch
  ```
  * To update, you use `git fetch` and `git checkout`/`git rebase` on your checkout
  * Benefit: No unnecessary downloading.
  * Benefit: Makes hacking nixpkgs very easy, because you already have a git checkout.
* `-I` flag with URL pinning the commit:
  ```sh
  sudo nixos-rebuild -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/6dc03726f61868c0b8020e9ca98ac71972528d8f.tar.gz switch
  ```
  * Drawback: Does not put the commit in a file, need to write a wrapper script to achieve that.
  * Drawback: Nix will re-download that tarball every now and then (depending on cache setting), because it is not pinned with a hash (even though there's a hash in the URL, nix doesn't know that this is a stable link).
  * Passing `-I nixpkgs=...` will make that the `nixpkgs` or `nixos` channel in `sudo nix-channel --list` is ignored; you might as well `sudo nix-channel --remove` them. However, if you do this, then `sudo nix-shell -p` to quickly try out packages will not work unless you also give it your pin with `-I` (without the `-I` it would pull from that channel, not your pin).
