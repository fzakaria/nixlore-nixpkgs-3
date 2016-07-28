From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nginx: Verify that configuration is syntactically correct"
Date: Thu, 28 Jul 2016 11:54:34 +0000
Message-ID: <17337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17337
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This breaks on nixops deployments:

```
2016/07/28 11:49:46 [emerg] 13847#0: open() "/srv/www/nixos.mayflower.de/channels/.redirects.conf" failed (2: No such file or directory) in /nix/store/p5iz8y608jp78r00fbq03c42mxpbjigc-nginx.conf:1266
nginx: configuration file /nix/store/p5iz8y608jp78r00fbq03c42mxpbjigc-nginx.conf test failed
```

The path /srv/www/nixos.mayflower.de/ obviously does not exist on the machine I deploy from. I'd strongly prefer reverting this.

(Copied from comment in original PR https://github.com/NixOS/nixpkgs/pull/17208#issuecomment-235873567)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17337
base-commit: 62f2f72e98453e0060c38d98930d2a3eabefeaae
