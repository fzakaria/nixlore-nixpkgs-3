From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: configure samba and rsync shares with sets
Date: Sun, 07 Dec 2014 20:58:27 +0000
Message-ID: <5254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5254
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First let me point out that the following snippet has the same meaning in Samba, Rsync, and Netatalk config files:

```
[srv]
path = /srv
```

This PR normalizes the share configuration between samba and rsync (and some day netatalk), so you can configure a share between the two like this:

```
  let srv = { path = "/srv"; "read only" = "yes"; comment = "public share"; }; in
  { services.samba.shares = { inherit srv };
    services.rsync.modules = { inherit srv };
  }
```

"types.attrsOf (types.attrsOf types.str)" may seem like a weak type for a config option but is no weaker than "extraConfig" options. It also prevents two modules from declaring the same share, something that is possible by concatenating extraConfigs.

This breaks the current rsyncd config, which is a currently list of submodels for modules (shares). I wrote the rsyncd service before I really knew what I was doing.

(BTW, this is me trying to PXE boot an installer with a nix store backed by samba rather than squashfs.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5254
base-commit: f8af3e2e4704f86ed8b3961ed676eda72034ff5e
