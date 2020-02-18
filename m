From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Consul systemd.service typo
Date: Tue, 18 Feb 2020 20:45:30 +0000
Message-ID: <80468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80468
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/consul.nix it says:
```
181         serviceConfig = {                                             
182           ExecStart = "@${cfg.package.bin}/bin/consul consul agent -config-di    r /etc/consul.d"
```

note the extra `consul` in the command

This is in both master and release-19.09.

I will post a PR for master in a minute, don't know you guys do backports to release(s).

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: consul
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80468
