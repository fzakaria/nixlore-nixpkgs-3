From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: upgrade pidgin to 2.13.0
Date: Sat, 19 May 2018 22:17:32 +0000
Message-ID: <40798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40798
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The current version of pidgin in nixpkgs is 2.12.0 while the latest from upstream is 2.13.0. 

I have a commit which implements the upgrade [here](https://github.com/emmanuelrosa/nixpkgs/commit/b74cd52d02cd5266a3d149f618854ff40824d2af) (note this also pulls in a new libpurple plugin for OMEMO). I'm going to use this for a while to see how it holds up, do the `nox` thing, and then a pull request.

I welcome testers since I obviously won't be using all the available plugins. If you want to try out `lurch`, the OMEMO implementation, install `pidgin` like this:

```
environment.systemPackages = with pkgs; [
       (pidgin.override { plugins = [ purple-lurch ]; })
];
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40798
