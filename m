From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elan: does not keep interpreter alive through nix gc
Date: Mon, 14 Dec 2026 07:58:11 +0000
Message-ID: <323961.c7691642166@nixpkgs.nixlore.dev>
In-Reply-To: <323961@nixpkgs.nixlore.dev>
References: <323961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323961#issuecomment-7691642166
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I believe this is still an issue. I recently garbage-collected and then noticed `lake build` wasn't working.

As a temporary fix (per toolchain version), uninstalling that version of the toolchain fixes the issue, with `lake build` then triggering a reinstall of the toolchain (and presumably `patchelf`ing the downloaded binary again).

This is what I observed shortly after deleting old generations and garbage-collecting:
```
$ lake build
error: command failed: 'lake'
info: caused by: No such file or directory (os error 2)

$ elan toolchain uninstall leanprover/lean4:v4.28.0
info: uninstalling toolchain 'leanprover/lean4:v4.28.0'
info: toolchain 'leanprover/lean4:v4.28.0' uninstalled

$ lake build
info: downloading https://releases.lean-lang.org/lean4/v4.28.0/lean-4.28.0-linux.tar.zst
... # The build succeeds
```
