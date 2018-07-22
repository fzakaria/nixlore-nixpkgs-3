From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libblockdev errors in journal
Date: Sun, 22 Jul 2018 23:52:04 +0000
Message-ID: <43989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43989
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run new VM with `services.udisks2.enable = true`, I see the following error in the journal:

```
Jul 22 23:43:01 nixos udisksd[1102]: udisks daemon version 2.7.6 starting
Jul 22 23:43:01 nixos udisksd[1102]: Failed to load config files: Failed to get contents of the config dir (/etc/libblockdev/conf.d/)Error opening directory “/etc/libblockdev/conf.d/”: No such file or directory. Using the built-in config
```

We probably need either `environment.etc."libblockdev/conf.d/00-default.cfg".source = "${pkgs.libblockdev}/etc/libblockdev/conf.d/00-default.cfg";` or hardcode the path to the default config to the source code.

nixpkgs: dae9cf6106da19f79a39714f183ed253c62b32c5

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43989
