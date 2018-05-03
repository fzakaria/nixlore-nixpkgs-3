From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-git does not handle submodules with spaces
Date: Thu, 03 May 2018 23:39:21 +0000
Message-ID: <39956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39956
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug manifests itself as showing the following error during `nix-prefetch-git`:
```
error: key does not contain a section: .url
```
I've tracked this down to this line:
https://github.com/NixOS/nixpkgs/blob/4d6a14e915b8e2f4142eaf54c225bbce0d75dd87/pkgs/build-support/fetchgit/nix-prefetch-git#L188

The `awk` command in that line ends up picking up the first word of the folder, instead of the entire folder. Changing that line to the following fixes this:
```
         dir=$(echo "$l" | awk '{for(i=1; i<NF-1; ++i) $i=$(i+1); NF-=2; print}')
```
This effectively deletes the first and last columns of the `git submodule status` line, cutting off the commit hash and tag, leaving the folder name intact.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39956
