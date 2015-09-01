From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing can't start because it can't find its binary
Date: Tue, 01 Sep 2015 17:23:58 +0000
Message-ID: <9596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9596
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something must have changed upstream because I get this now in my log files:

```
Failed at step EXEC spawning /nix/store/5s3k9550cai96ixxarbf57yr16xgyzzv-go1.5-syncthing-0.11.22/bin/syncthing: No such file or directory
```

Building `syncthing` from master then shows a directory structure as follows (shortened):

```
result
`-- share
    `-- go
        |-- pkg
        |   `-- linux_amd64
        |       `-- github.com
        |           `-- syncthing
        |               `-- syncthing
        |                   `-- lib
        `-- src
            `-- github.com
                `-- syncthing
                    `-- syncthing
                        |-- [ ... ]
                        [ ... ]
```

It looks like there's a good chunk of stuff missing. :-/

/cc @ctheune @matejc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9596
