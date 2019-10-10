From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: munin-node cannot start
Date: Thu, 10 Oct 2019 19:05:41 +0000
Message-ID: <70930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70930
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`services.munin-node` is broken (cannot start). It seems due to a perl change in v5.30.

Ref.
https://github.com/munin-monitoring/munin/issues/1202
https://rt.perl.org/Public/Bug/Display.html?id=134194
https://github.com/Perl/perl5/pull/23/commits/15dbe1afb2073e311b185cf095649621e6a4bfbf

**To Reproduce**
```
  services = {
    munin-node.enable = true;

    munin-cron = {
      enable = true;
      hosts = ''
        [${config.networking.hostName}]
        address localhost
      '';
    };
  };
```
After activating the configuration, `systemctl --failed` shows `munin-node.service` in failed status.

**Expected behavior**
Munin would generate some plugins in /etc/munin/plugins and `munin-node.service` should be working.

**Metadata**
NixOS 19.09 (regression from 19.03).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70930
