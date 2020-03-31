From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode fails to build due to desktop file validation
Date: Tue, 31 Mar 2020 04:57:07 +0000
Message-ID: <83846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83846
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
vscode is no longer able to produce an override which includes extensions.

I git bisected it to 9665977f4cca4333add0a061db78daa2b650f0b0 

cc @worldofpeace 

to reproduce:
```
nix-build -E "with import ./. {}; vscode-with-extensions.override { vscodeExtensions = with vscode-extensions; [ ms-vscode-remote.remote-ssh ];}"
```

```
$ nix-build -E "with import ./. {}; vscode-with-extensions.override { vscodeExtensions = with vscode-extensions; [ ms-vscode-remote.remote-ssh ];}"
these derivations will be built:
  /nix/store/dcrmlf7vax4ksy7lgwlacqmbbhgiam9a-code-url-handler.desktop.drv
  /nix/store/ixbcwj7mjx4cqwzip4f885qihz23bi7r-code.desktop.drv
  /nix/store/nxrjisrdafnrf7j3psq3fqxflyr63vnv-VSCode_1.43.0_linux-x64.tar.gz.drv
  /nix/store/8qjcw0mrq6byqa5cyhvlf5vj9l5n1ag3-vscode-1.43.0.drv
  /nix/store/r4lhsfphyhwsvdwwwh7ilk7p8sr2rfi0-vscode-extensions.drv
  /nix/store/01vd6miz98m65hpk742xna8fb48a5z1m-vscode-with-extensions-1.43.0.drv
building '/nix/store/r4lhsfphyhwsvdwwwh7ilk7p8sr2rfi0-vscode-extensions.drv'...
building '/nix/store/dcrmlf7vax4ksy7lgwlacqmbbhgiam9a-code-url-handler.desktop.drv'...
building '/nix/store/ixbcwj7mjx4cqwzip4f885qihz23bi7r-code.desktop.drv'...
building '/nix/store/nxrjisrdafnrf7j3psq3fqxflyr63vnv-VSCode_1.43.0_linux-x64.tar.gz.drv'...
Running desktop-file validation
/nix/store/3l89k3y5f6x65wb5zfja9vya3xr6x35f-code-url-handler.desktop/share/applications/code-url-handler.desktop: error: value "@out@/share/pixmaps/code.png" for key "Icon" in group "Desktop Entry" looks like a relative path, instead of being an absolute path to an icon or an icon name
/nix/store/3l89k3y5f6x65wb5zfja9vya3xr6x35f-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE;" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
Running desktop-file validation
/nix/store/nnci669k7fh3izay9wf0b3z83lifqy86-code.desktop/share/applications/code.desktop: error: value "@out@/share/pixmaps/code.png" for key "Icon" in group "Desktop Entry" looks like a relative path, instead of being an absolute path to an icon or an icon name
/nix/store/nnci669k7fh3izay9wf0b3z83lifqy86-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE;" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
/nix/store/nnci669k7fh3izay9wf0b3z83lifqy86-code.desktop/share/applications/code.desktop: error: value "@out@/share/pixmaps/code.png" for key "Icon" in group "Desktop Action new-empty-window" looks like a relative path, instead of being an absolute path to an icon or an icon name
created 1 symlinks in user environment
builder for '/nix/store/dcrmlf7vax4ksy7lgwlacqmbbhgiam9a-code-url-handler.desktop.drv' failed with exit code 1
cannot build derivation '/nix/store/8qjcw0mrq6byqa5cyhvlf5vj9l5n1ag3-vscode-1.43.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/01vd6miz98m65hpk742xna8fb48a5z1m-vscode-with-extensions-1.43.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/01vd6miz98m65hpk742xna8fb48a5z1m-vscode-with-extensions-1.43.0.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83846
