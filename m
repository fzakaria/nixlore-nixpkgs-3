From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Conflicting definitions are checked even when their use is wrapped in `mkIf false`
Date: Sun, 28 May 2017 15:59:56 +0000
Message-ID: <26187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26187
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I defined a two NixOS module, say `my-consul1.nix` and `my-consul2.nix`, each of which declares `services.consul = { enable = True }`.

Then, if I do

```
    services.my-consul1 = mkIf true {
      enable = true;
    };
    services.my-consul2 = mkIf false {
      enable = true;
    };
```

it complains:

```
error: The option `services.consul.enable' has conflicting definitions, in `my-consul1.nix' and `my-consul1.nix'.
```

Why is that? Shouldn't my use of `mkIf true` and `mkIf false` make sure that these two don't conflict?


## Technical details

* Nixpkgs version: f93654c492526f4d527fa285ac9646fb29e3c251

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26187
