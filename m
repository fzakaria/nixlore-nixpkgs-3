From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: IndexDB still broken on Firefox 71
Date: Fri, 03 Jan 2020 21:00:02 +0000
Message-ID: <76899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76899
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
in https://github.com/NixOS/nixpkgs/commit/6c793254dacfe35f730abb8b9be1e35bf1844238 indexDB was supposedly fixed. But in riot.im E2E encryption is broken with:
```
IndexedDBStore failure, degrading to MemoryStore [object Object]: ""
```

**To Reproduce**
Steps to reproduce the behavior:
1. open a riot-im client (riot.im/app)
2. start an E2E encrypted chat with someone (for example me! [@dandellion:dodsorf.as](https://matrix.to/#/@dandellion:dodsorf.as))
3. Fail at reading the messages :S

**Additional context**
https://github.com/vector-im/riot-web/issues/11711 has a few nixos users confirming this
https://github.com/vector-im/riot-web/issues/11606 more information

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.91, NixOS, 19.09.1690.0d9055a2ac2 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(dan): `"home-manager-19.09, nixos-19.09.1693.eab4ee0c27c, nixos-unstable-20.03pre206632.b0bbacb5213"`
 - channels(root): `"nixos-19.09.1693.eab4ee0c27c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: firefox
```

@maralorn 

@andir

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76899
