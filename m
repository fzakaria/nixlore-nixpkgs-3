From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/taskserver: Firewall is opened on all interfaces
Date: Sun, 15 Sep 2019 13:07:57 +0000
Message-ID: <68839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68839
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

If `services.taskserver.listenHost` is changed from its default value of `localhost`, the module sets

```
networking.firewall.allowedTCPPorts = [ cfg.listenPort ];
```

This option is interface-agnostic, and doesn't allow the user to restrict access to a single
interface easily.

**Expected behavior**

There should be a way to allow access on only some interfaces, even if `listenHost` was set.

Some modules have an `openFirewall` option, which would solve this nicely. With a default of true, backwards compatibility would be kept.

I'll send a PR if that sounds good.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services.taskserver.listenHost
```

cc @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68839
