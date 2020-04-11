From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild: stack overflow without trace
Date: Sat, 11 Apr 2020 13:11:08 +0000
Message-ID: <84995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84995
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

My nixos-rebuild is failing and I don't know how to debug it because trace is empty.

EDIT: There's something wrong in nixos-unstable. I get this error with nixos-unstable (commit `9b0d2f3fd15`) but not with a few weeks older commit `3320a06049f`.

How can I debug this without trace?

**To Reproduce**

```
$ sudo nixos-rebuild test --show-trace
building Nix...
building the system configuration...
error: stack overflow (possible infinite recursion)
```

**Expected behavior**

Successful rebuild or some informative trace.

**Additional context**
Add any other context about the problem here.

**Metadata**

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.28, NixOS, 20.09.git.3320a06049fM (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84995
