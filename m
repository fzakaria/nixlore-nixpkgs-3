From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build `vscodium` (non-branded VSCode) from Source
Date: Sun, 18 Jun 2017 13:19:25 +0000
Message-ID: <26698.c309277318@nixpkgs.nixlore.dev>
In-Reply-To: <26698@nixpkgs.nixlore.dev>
References: <26698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26698#issuecomment-309277318
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to build vscode from source with the electron build from nixpkgs (so we don't need to change the electron build).
 * You need a patched version of `node-native-keymap`, I have submitted a [PR](https://github.com/Microsoft/node-native-keymap/pull/9)
 * Then you just need to replace the electron binary with ours (after building vscode):
```
nix-build '<nixpkgs>' -A electron -o nixpkgs-electron
ln -sf nixpkgs-electron/lib/electron/electron .build/electron/code-oss
```
vscode has a wrapper around npm and also downloads packages during the build.  I haven't yet figured out how to integrate that with our node.js infrastructure.
