From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dunst: doesn't read ~/.config/dunst/dunstrc
Date: Thu, 04 Dec 2014 16:37:58 +0000
Message-ID: <5222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5222
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The man pages for dunst say: 

```
CONFIGURATION
An example configuration file is included (usually /usr/share/dunst/dunstrc).  
To change the configuration, copy this file to ~/.config/dunst/dunstrc and 
edit it accordingly.
```

However, the current expression patches the source to hard-code the example configuration as the default settings:

```
patchPhase = ''
  substituteInPlace "settings.c" \
    --replace "xdgConfigOpen(\"dunst/dunstrc\", \"r\", &xdg" "fopen(\"$out/share/dunst/dunstrc\", \"r\""
'';
```

This prevents dunst from reading a user's local settings.  I understand the desire for nice defaults, but this breaks the program's expected functionality.

cc @iElectric

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5222
