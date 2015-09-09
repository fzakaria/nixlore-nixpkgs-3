From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tool to sort mirrors list by distance
Date: Wed, 09 Sep 2015 13:19:45 +0000
Message-ID: <9751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9751
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This clicked in my head while I was stopping system rebuild to manually download huge `texLive` tarballs from an another Debian mirror (a routine which I perform each time `texLive` needs to be redownloaded). We can write a tool which:
1. Takes `pkgs/build-support/fetchurl/mirrors.nix`
2. For each group of hosts there, sorts them by e.g. average ping.
3. Resulting file can be placed to `/etc/nixos` and used via some `config` option.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9751
