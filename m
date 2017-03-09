From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ostinato: fix build
Date: Thu, 09 Mar 2017 14:00:48 +0000
Message-ID: <23667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23667
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
With libpcap 1.8.1 programs that define `HAVE_REMOTE` macro fail to build. See debian bug [report](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=843384). These include package ostinato (and probably others) which is needed for release 17.03 (issue #23253).

I added the debian patch to libcap and update ostinato.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using (still running)
- [x] Tested execution of all binary files
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23667
base-commit: ccebeca50046b0181027eb9586686826f44bee20
