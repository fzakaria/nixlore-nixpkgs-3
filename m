From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: "Save as Admin" broken
Date: Mon, 05 Jul 2021 06:55:38 +0000
Message-ID: <49643.c873853897@nixpkgs.nixlore.dev>
In-Reply-To: <49643@nixpkgs.nixlore.dev>
References: <49643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49643#issuecomment-873853897
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, I run into this too and tried so long until I fixed it for me. Seems to run stable by now, so I am sharing my fix.

The key thing was to patch the node_modules packages like descriped in this other issue https://github.com/NixOS/nixpkgs/issues/76526#issuecomment-569131432

However that didn't work out of the box. What was missing is to NOT repack everything using asar, but just leaving the files uncompressed as plain files. Then everything works. (The compressing with asar seems to be either buggy or vscode has an created an individual compressing routine).

I created an overlay for me which you can easily install to your system for testing it. It includes my personal setup for vscode extensions and enables vscode-insiders for me. All this you probably don't need, but it is always good to have something complete where you know it works at least for someone else ;)

Here is the patch part of the overlay:
https://github.com/schlichtanders/nixos-personal/blob/main/overlays/overlay-vscode.nix#L78-L103

```nix
# sudo-prompt has hardcoded binary paths on Linux and we patch them here
# combining information from https://github.com/NixOS/nixpkgs/blob/fc553c0bc5411478e2448a707f74369ae9351e96/pkgs/tools/misc/etcher/default.nix#L49y
# and https://github.com/NixOS/nixpkgs/issues/76526#issuecomment-569131432
# and https://www.codepicky.com/hacking-electron-restyle-skype/
postPatch = (old.postPatch or "") + ''
  # PATCHING RUN AS SUDO
  # --------------------
  # where to find the node.js librar .asar was described here https://github.com/NixOS/nixpkgs/issues/76526#issuecomment-569131432
  packed="resources/app/node_modules.asar"
  # we unpack directly into the same name without .asar ending,
  # which is adapted from hacking-skype-tutorial https://www.codepicky.com/hacking-electron-restyle-skype/
  unpacked="resources/app/node_modules"
  
  ${final.nodePackages.asar}/bin/asar extract "$packed" "$unpacked"
  # we change paths to pkexec and bash
  # as described here https://github.com/NixOS/nixpkgs/blob/fc553c0bc5411478e2448a707f74369ae9351e96/pkgs/tools/misc/etcher/default.nix#L49y
  sed -i "
    s|/usr/bin/pkexec|/run/wrappers/bin/pkexec|
    s|/bin/bash|${final.bash}/bin/bash|
  " "$unpacked/sudo-prompt/index.js"
  # delete original .asar file, as the new unpacked is now replacing it
  rm -rf "$packed"

  # PATCHING GLOBAL SEARCH
  # ----------------------
  chmod +x resources/app/node_modules/vscode-ripgrep/bin/rg
  '';
```

As a little extra, I also fixed the global search feature, which seemed to have been broken as well.
Enjoy
