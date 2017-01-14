From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Make services.xserver.xkbDir conflict free when overriden.
Date: Sat, 14 Jan 2017 17:53:43 +0000
Message-ID: <21888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21888
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I was looking into adding extra symbol maps to the xkb directory, and wanted to override the `services.xserver.xkbDir` option.  Unfortunately, the `enlightment`, `kde4` and `kde5` desktop manager are also defining `environment.etc.*.target = "X11/xkb"`.

Lists are not modular, which implies that one cannot prevent the error to happen unless the exact same source is used, which implies to override `xkbeyboard_config` to make it work.

###### Things done

- Built on platform(s)
   - [x] NixOS

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21888
base-commit: 34b6f1f18b22743de12eac6397fffd108512dd7d
