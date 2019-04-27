From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: meta.platforms is broken
Date: Sat, 27 Apr 2019 20:40:04 +0000
Message-ID: <60345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60345
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once upon a time, `meta.platforms` contained more-or-less sensible information:
```
$ nix-env -f channel:nixos-17.09 -qaA geeqie --json | jq .[].meta.platforms
[
  "aarch64-linux",
  "armv5tel-linux",
  "armv6l-linux",
  "armv7l-linux",
  "mips64el-linux",
  "i686-linux",
  "x86_64-linux"
]
```

Now, however, it contains a lot of irrelevant information, and **omits the thing that matters**, namely the platform names (e.g. `x86_64-linux`):
```
$ nix-env -f channel:nixos-19.03 -qaA geeqie --json | jq .[].meta.platforms
[
  {
    "abi": {
      "_type": "abi",
      "name": "gnu"
    },
    "kernel": {
      "_type": "kernel",
      "execFormat": {
        "_type": "exec-format",
        "name": "elf"
      },
      "families": {},
      "name": "linux"
    }
  },
  {
    "abi": {
      "_type": "abi",
      "float": "soft",
      "name": "gnueabi"
    },
    "kernel": {
      "_type": "kernel",
      "execFormat": {
        "_type": "exec-format",
        "name": "elf"
      },
      "families": {},
      "name": "linux"
    }
  },
  {
    "abi": {
      "_type": "abi",
      "float": "hard",
      "name": "gnueabihf"
    },
    "kernel": {
      "_type": "kernel",
      "execFormat": {
        "_type": "exec-format",
        "name": "elf"
      },
      "families": {},
      "name": "linux"
    }
  },
  {
    "kernel": {
      "_type": "kernel",
      "execFormat": {
        "_type": "exec-format",
        "name": "elf"
      },
      "families": {},
      "name": "linux"
    }
  }
]
```

This broke the display of supported platforms at https://nixos.org/nixos/packages.html. It also seems horribly over-engineered to me. (I mean, it's one thing to be able to map platform types to information like executable formats, but it's going rather too far to use that information to *identify* the platform.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60345
