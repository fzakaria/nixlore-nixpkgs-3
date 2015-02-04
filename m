From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] android-udev-rules: add package
Date: Wed, 04 Feb 2015 20:11:57 +0000
Message-ID: <6153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6153
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows one to do

```
  environment.udev.packages = with pkgs; [ android-udev-rules ];
  users.extraGroups.adbusers = {};
  users.extraUsers.myuser.extraGroups = [ "adbusers" ];
```

and access his device (with `fastboot` or `adb`) without root rights.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6153
base-commit: b22a1ff683c8fe97aa80df8ee1fbb171e5f5fdea
