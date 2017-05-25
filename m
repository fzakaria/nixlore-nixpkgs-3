From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] CoreFounation: 10.9 -> 10.10
Date: Thu, 25 May 2017 16:50:26 +0000
Message-ID: <26091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26091
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I'm not sure if this fixes any known issues, but nixpkgs doesn't work on 10.9 anymore and most of the frameworks where updated to 10.11. I tested a bunch of things and have not noticed any issues, but I could start a darwin jobset or test some more things to make sure nothing breaks.

@copumpkin This was actually surprisingly straightforward (except for ICU). Hopefully this will be even easier next time, when(/if) apple ever releases the sources. Thank you for all the work to get it to this point!

###### Things done

- [x] Tested without Xcode
- Built on platform(s)
   - [x] macOS
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
  - [x] unstable
  - [x] nix-repl
  - [x] nox
  - [x] python
  - [x] ruby
  - [x] mysql
  - [x] emacs
  - [x] emacsMacport
  - [x] vim
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26091
base-commit: 77b7fca58805f83c88c8575e36943effb937d5a1
