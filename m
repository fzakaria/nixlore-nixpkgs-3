From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: question: should lib.cleanSource remove cmake cache files ?
Date: Wed, 20 Sep 2017 15:19:42 +0000
Message-ID: <29605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29605
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I've got a wireshark-custom overlay with `src = super.lib.cleanSource ~/wireshark;`
So I compile my program with `nix-shell -A wireshark-custom '<nixpkgs>'` but then, when I want to install it via `nix-env -iA wireshark-custom` I get this error:

`CMake Error: The current CMakeCache.txt directory /tmp/nix-build-wireshark-dev.drv-0/wireshark/build/CMakeCache.txt is different than the directory /home/teto/wireshark/build where CMakeCache.txt was created. This may result in binaries being created in the wrong place. If you are not sure, reedit the CMakeCache.txt`

I wonder if `super.lib.cleanSource` shouldn't ignore the "build" directory during the unpackPhase (potentially harmful) or at least remove CMakeCache.txt/CMakeFiles ? I can send a PR if that's the case.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29605
