From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildkite service fails to start when secrets aren't globally readable
Date: Fri, 12 Jul 2019 15:27:13 +0000
Message-ID: <64670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64670
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is a simple one:

The `preStart` script in https://github.com/NixOS/nixpkgs/blob/f62f744ac2e7650dd458a9474005e5d5eae18617/nixos/modules/services/continuous-integration/buildkite-agent.nix#L210-L227

runs as `User = "buildkite-agent";` further down, and it can't do its `cat`ing of e.g. the private key file if that one doesn't have `chmod o+r`.

To fix that, this should have `PermissionsStartOnly=true` so that the `preStart` runs as `root`, and the script should `chown` the created directories to `buildkite-agent`.

### Steps to reproduce

```nix
  services.buildkite-agent = {
    enable = true;
    tokenPath = "/var/lib/buildkite/secret-agent-token";
    openssh.privateKeyPath = "/var/lib/buildkite/ssh/id_rsa";
    openssh.publicKeyPath = /var/lib/buildkite/ssh/id_rsa.pub;
  };
```

where `/var/lib/buildkite/ssh/id_rsa` has permissions

```
-rw------- 1 buildkite-agent root 1.8K Jul 12 12:07 /var/lib/buildkite/ssh/id_rsa
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64670
