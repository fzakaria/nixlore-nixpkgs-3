From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: branches for channels
Date: Tue, 14 Mar 2017 17:16:35 +0000
Message-ID: <23896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23896
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nix channel snapshots are a great way to keep your expressions up to date, but being read-only it makes them hard to hack on when something needs to be changed, and without knowing what commit it is, it's hard to PR changes if necessary. For example, as of this writing the current nixpkgs-unstable commit is `26625c9`. I know this only by looking at the effective url of `https://nixos.org/channels/nixpkgs-unstable` -- if there's another solution, I don't know what it is.

 I think it would be a good idea to maintain branches for channels, so that users could clone `nixpkgs` and do something like

```
$ cd nixpkgs
$ git checkout nixpkgs-unstable
$ git pull
```

This would be really helpful for development, and also provide a well-established mechanism for updates/rollbacks/etc.

An alternative, or complementary, approach is to make a tag whenever a channel is released. For example the aforementioned `26625c9` commit might be tagged `nixpkgs-unstable-2017-08-03` or somesuch.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23896
