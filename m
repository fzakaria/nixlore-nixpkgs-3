From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virt-manager cannot save settings anymore
Date: Tue, 29 Apr 2014 21:02:09 +0000
Message-ID: <2448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2448
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since not long ago, virt-manager lost its ability to save its settings:

```
$ virt-manager --no-fork  # to see console output
[...]
(.virt-manager-wrapped:24607): dconf-WARNING **: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
```

Changing a setting and restarting the application shows that the new setting is lost and the old setting is back.

I tried to fix it with `$GSETTINGS_SCHEMA_DIR` like I've seen in several commits lately, but it didn't work for me. If my grep skills are any good, `ca.desrt.dconf` is provided by the `gnome3.dconf` package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2448
