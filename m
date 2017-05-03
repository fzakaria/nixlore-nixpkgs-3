From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin stable channel on top of release-XX.XX branches
Date: Wed, 03 May 2017 12:21:57 +0000
Message-ID: <25479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25479
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As we have [11 mac machines](http://hydra.nixos.org/machines) as part of our build farm today, it's worth considering having stable macOS channel.

NixOS stable releases are in branches `release-XX.XX`, I think that's where macOS stable should live as well because:

- any security upgrades need to be applied only once per stable release
- same stable branch can be used between NixOS hosts and macOS users (this one is crucial)

I propose we add:

- [x] [nixpkgs-17.09-darwin` hydra jobset building `release-17.09` git branch](https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-17.09-darwin#)
- [x] [nixpkgs-17.09-darwin channel to http://nixos.org/channels/](https://github.com/NixOS/nixos-org-configurations/pull/37)
- [ ] document macOS stable branch and make the announcement
- [ ] [ZHF](https://github.com/NixOS/nixpkgs/issues/29221)

~~For a testing period we could setup 17.03, then officially announce support in 17.09.~~

@domenkozar will roll this out as part of 17.09

cc @edolstra @NixOS/darwin-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25479
