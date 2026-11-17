From: "NoobInTheNet" <NoobInTheNet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgbackrest: 2.58.0 -> 2.60.2
Date: Tue, 17 Nov 2026 17:08:48 +0000
Message-ID: <589381.c6955182056@nixpkgs.nixlore.dev>
In-Reply-To: <589381@nixpkgs.nixlore.dev>
References: <589381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589381#issuecomment-6955182056
X-GitHub-Login: NoobInTheNet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117170848.q-Q0Jv9L3QQmd64ZbjCJ0Jfe7G9u3HREP1JJPTkm3a8@z>

Thanks for this. I needed 2.60.1 on Linux, so I applied the same changes as an override on `nixos-26.05` and built for `aarch64-linux`. The build fails at the first generated file:

```
[1/196] Generating src/command/help/help.auto.c.inc with a custom command
FAILED: [code=126] src/command/help/help.auto.c.inc
/build/source/src/../build/build.py help --repo-path=../source/src/command/help/../../.. --build-path=.
sh: /build/source/src/../build/build.py: /usr/bin/env: bad interpreter: No such file or directory
```

`build/build.py` starts with `#!/usr/bin/env python3`, and the Linux sandbox has no `/usr/bin/env`. The Darwin sandbox is looser, which is probably why it built there. The CI jobs here only evaluate the package on Linux, they do not build it.

This fixed it for me:

```nix
postPatch = ''
  patchShebangs --build build/build.py
'';
```

With that line the package builds on `aarch64-linux`, and `archive-push`, `stanza-create` and a WAL archive test against two posix repositories run fine with the result. I have not built `x86_64-linux` or run `nixosTests.pgbackrest`.
