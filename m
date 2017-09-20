From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Possible to add check for nix.conf validity before switching configuration?
Date: Wed, 20 Sep 2017 12:00:04 +0000
Message-ID: <29592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29592
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I use `nixops` and accidentally deployed

```nix
{ nix.extraOptions "ssh-substituter-hosts myhost"; }
```

(missing an `=`) instead of

```nix
{ nix.extraOptions = "ssh-substituter-hosts = myhost"; }
```

Now my `nix.conf` contains invalid contents, and `nix-copy-closure` fails with

```
error: illegal configuration line ‘ssh-substituter-hosts myhost’ in ‘/etc/nix/nix.conf’
```

so I cannot use nixops any more to fix the problem, and have to fix each host individually.

Is it possible to somehow add a check phase so that switching to a configuratin will fail if the `nix` of that configuration can't understand the `nix.conf` of that configuration, to prevent this issue?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29592
