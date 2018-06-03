From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma5: all menus gone after upgrade
Date: Sun, 03 Jun 2018 15:08:36 +0000
Message-ID: <41416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41416
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After an upgrade I lost a working Plasma5. 

I did log out and log in again. 

There is no task bar,  panel, or K menu button.

I used to use the following if I did an upgrade in a running session, which stopped working.

```
#!/bin/sh
kquitapp5 plasmashell; plasmashell &
disown
```

```
timeout 15s plasmashell 
```
results in no output at all where previously it would output a lot of warnings indicating that at least something was happening.

`strace plasmashell` ends (before I kill it) with:

`futex(0x8f8b10, FUTEX_WAIT_PRIVATE, 0, NULL`. 

### Steps to reproduce

Unknown, other than using Plasma5. Others will likely also see this, because I don't do anything special with Plasma5.

### Nice to have

A test that would run a simulated desktop session would be nice to have. This would also allow me to make upgrades unattended.

Perhaps this is something the Plasma team should setup, but at such times I am considering to switch desktop environment to something less advanced for reliability reasons.

Plasma5 is the least reliable program I have on my system.

## Technical details

Please run - system: `"x86_64-linux"`
 - host os: `Linux 4.14.43, NixOS, 18.03.git.03ba84e (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - nixpkgs: https://github.com/NixOS/nixpkgs/tree/03ba84eb56559d23031261a9fb744cbf9f7062c3

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41416
