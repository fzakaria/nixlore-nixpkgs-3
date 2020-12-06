From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch doesn't detect cuda 10-supported card
Date: Sun, 06 Dec 2020 20:07:28 +0000
Message-ID: <75079.c739555984@nixpkgs.nixlore.dev>
In-Reply-To: <75079@nixpkgs.nixlore.dev>
References: <75079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75079#issuecomment-739555984
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk

> what would you expect such a declaration to do?

Hmm... I retreat on the whole forward declaration idea... But the problem is there, and it's about "running" things. Preparing environment to run nix-built things. Outside the scope of "building" things.

- I add a pytorch-dependent derivation to the `apps` output of a flake and try `nix run .#my-app`.

  Outside nix such app would locate libcuda and GL stuff using system's impurities (e.g. I see `strace` on an opensuse machine to locate one in `/usr/lib`). With nix (whether using nixpkgs, or through mach-nix, or pip-installed in `venvShellHook`) I have modified RUNPATHs (and maybe more) and there doesn't seem to be a way to force it to find cuda (neither with `LD_LIBRARY_PATH` nor with `/run/opengl-driver`). Similarly, `nix run nixpkgs#kitty` and `nix run nixpkgs#qutebrowser` fail. Instead, I should be doing e.g. `nixGLIntel nix run nixpkgs#qutebrowser`
