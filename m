From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: refactor tarsnap backup service module
Date: Tue, 10 Mar 2015 10:48:59 +0000
Message-ID: <6739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6739
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using this myself, appears to work as advertised thus far.

Major changes
- Port to systemd timers: for each archive configuration is created a
  `tarsnap@archive-name.timer` which triggers the instanced service unit
- Rename the `config` option to `archives`
- Rename the `directories` option to `paths`

Minor/superficial improvements
- Restrict tarsnap service capabilities
- Use `dirOf` builtin
- Set executable bit for owner of tarsnap cache directory
- Set `IOSchedulingClass` to `idle`
- Humanize numbers when printing stats
- Rewrite most option descriptions
- Simplify assertion

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6739
base-commit: 8196130a1d922f24e77026d88859b824b15e40ba
