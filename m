From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [WIP] display/desktop managers: change enable to enums
Date: Sat, 30 Apr 2016 04:28:43 +0000
Message-ID: <15096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15096
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work in progress

Example of what would it be to turn related `foo.enable` options in one `enum` option.

The code is just for demonstration purpose and not supposed to work or do anything else than breaking configurations at current time.
I just would like to gather feedback on this approach before doing a real implementation or abandoning it.

For example now to enable `kde4` there is 3 settings to change:

```
services.xserver.enable = true;
services.xserver.displayManager.kdm.enable = true;
services.xserver.desktopManager.kde4.enable = true;
```

and as each `desktopManager` options are unrelated it is possible to do things like:

```
services.xserver.desktopManager.kde4.enable = true;
services.xserver.desktopManager.xfce.enable = true;
```

With this approach we can enable a desktop manager in one option:

```
services.xserver.desktopManager.enabled = "kde4";
```

The display manager will be set to the one fitting the desktop manager by default, but it is also possible to explicitly set one:

```
services.xserver.desktopManager.enabled = "kde4";
services.xserver.displayManager.enabled = "lightdm";
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15096
base-commit: 5a0cde6c19dedd65d34617f48d7433b16862b67d
