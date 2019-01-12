From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd's PermissionsStartOnly is deprecated
Date: Sat, 12 Jan 2019 18:56:54 +0000
Message-ID: <53852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53852
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/systemd/systemd/pull/10802:

`PermissionsStartOnly` is deprecated ([but not yet removed](https://github.com/systemd/systemd/pull/10802#issuecomment-439446299)); the replacement are the `Special executable prefixes` mentioned in https://www.freedesktop.org/software/systemd/man/systemd.service.html#ExecStart=.

We have many occurrences this in nixpkgs (as per commit ad23ea312d37b8086ea62bd6be33c2c07e5a9963):

```
% git grep PermissionsStartOnly upstream/master | wc -l
130
```

It's not urgent, as it still works right now, but it's problematic that you can't any longer find any docs about a feature that we use almost everywhere.

---

Fixing it isn't totally trivial because `PermissionsStartOnly` is/was a separate setting, but with the new approach we actually have to write characters in front of `ExecStartPre` lines and so on.

**Edit:** Another key problem is that `serviceConfig` is an attrset, so you cannot use it to do what systemd allows: Creating multiple `ExecStart` lines (or similar lines) like:

```
ExecStart=+...something here...
ExecStart=...something else here...
```

because in an attrset there can be only 1 `ExecStart`. **Edit:** Likely workaround for that in https://github.com/NixOS/nixpkgs/issues/53852#issuecomment-751409369.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53852
