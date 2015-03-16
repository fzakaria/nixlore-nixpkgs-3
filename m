From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Yakuake: hardcode path to konsole
Date: Mon, 16 Mar 2015 18:57:47 +0000
Message-ID: <6838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6838
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea how this worked before.

Yakuake [uses](https://github.com/panzi/Yakuake/blob/master/app/terminal.cpp#L59) `KPluginLoader`, which looks for the library in lots of different weird places but not the correct one. For me it whined that it couldn’t find Konsole and `strace` gave this:

```
access("/home/kirrun/.kde/lib/kde4/konsolepart.so", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/2qj7f5r1c3jz1n3zbn2dmj8n6damlfc9-kdelibs-4.14.3/lib/kde4/konsolepart.so", R_OK) = -1 ENOENT (No such file or directory)

access("/home/kirrun/.kde/lib/./libkonsolepart", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/2qj7f5r1c3jz1n3zbn2dmj8n6damlfc9-kdelibs-4.14.3/lib/./libkonsolepart", R_OK) = -1 ENOENT (No such file or directory)

access("/home/kirrun/.kde/lib/kde4/konsolepart.so", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/2qj7f5r1c3jz1n3zbn2dmj8n6damlfc9-kdelibs-4.14.3/lib/kde4/konsolepart.so", R_OK) = -1 ENOENT (No such file or directory)

access("/home/kirrun/.kde/lib/./libkonsolepart", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/2qj7f5r1c3jz1n3zbn2dmj8n6damlfc9-kdelibs-4.14.3/lib/./libkonsolepart", R_OK) = -1 ENOENT (No such file or directory)
```

@urkud

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6838
base-commit: 56bb114905676bc57387a58d920cd0a5c0520eed
