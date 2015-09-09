From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: substitute / substituteInPlace don't fail on missing files
Date: Wed, 09 Sep 2015 09:32:44 +0000
Message-ID: <9744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9744
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, the upower expression has:

```
      substituteInPlace src/notify-upower.sh \
        --replace /usr/bin/dbus-send ${dbus_tools}/bin/dbus-send
```

but `src/notify-upower.sh` doesn't exist. The builder just prints

```
cat: src/notify-upower.sh: No such file or directory
```

and continues.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9744
