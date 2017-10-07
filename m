From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: infinite recursion
Date: Sat, 07 Oct 2017 13:12:47 +0000
Message-ID: <30190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30190
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

our reverse-proxy can be configued in two ways:

* various `lib.mkOptions`
* hardcoded directory path /var/lib/reverse-proxy/extraConfigs (points to configuration files)

the problem i want to have solved is to make the 'hardcoded' direcotry changeable using a function argument (`nix-build --arg`) or even better by using a `lib.mkOption` but both lead to `infinite recursion` and according to https://stackoverflow.com/questions/45144662/using-imports-with-argument-given-by-lib-mkoption:

> is a note about how NixOS module system works. One of it's assumtions is - you can't branch or otherwise control the number of included modules dynamically based on other config options. That's why many modules define module.enable option, which allows that.
> So, back to your question, imports clause can't depend on config.services.nixcloud-reverse-proxy.configDir, because config variables requires all imports to be already merged. That hardly can be fixed with current module system. Perhaps it's possible to overcome this by using another variable (not config), but is that what you want?

thoughts on possible solutions: 

* using a dynamically generated `wrapper.nix` with the hardcoded path loaded using: `extraConfigsDir = if (builtins.pathExists ./wrapper.nix) then (import ./wrapper.nix) else "/var/lib/nixcloud/reverse-proxy/extraConfigs";` works but then i have to take care of a dynamically generated file in my source base and it doesn't work with hydra CI well either
* i've been using `builtins.getEnv` which lets me pass a variable path but it needs to be done outside the nix code evaluation, that said, before running `nix-build` or `nixos-rebuild`. i want to do CI with nixos tests and there i can't set this environment variable beforehead.
* there is `mkIf` and i wonder if there is another workaround or hack which enables me to dynamically chang that directory path from the nix context itself

# code from modules.nix
```
  /* Given a config set, expand mkMerge properties, and push down the
     other properties into the children.  The result is a list of
     config sets that do not have properties at top-level.  For
     example,

       mkMerge [ { boot = set1; } (mkIf cond { boot = set2; services = set3; }) ]

     is transformed into

       [ { boot = set1; } { boot = mkIf cond set2; services = mkIf cond set3; } ].

     This transform is the critical step that allows mkIf conditions
     to refer to the full configuration without creating an infinite
     recursion.
  */
```

where would i have to start to modify the module system to make this 'dynamic path' possible?

if required i can provide code snippets and examples to all my steps i've taken so far. i want a reasonable implementation but i'm not very familiar with the module system in nixos to do it on my own. i can provide funding for this endavour.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30190
