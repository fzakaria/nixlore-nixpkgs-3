From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `su` doesn't set NIX_PATH to correct channel
Date: Sat, 07 Sep 2019 04:00:23 +0000
Message-ID: <68242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68242
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit










Sorry if this is noise but I figured I should mention this since this may be a real issue.

`su` doesn't set `/home/testuser1/.nix-defexpr/channels` as the first component of NIX_PATH. Logging in as an actual user does. Here's a session:

```
$nix --version                                                                                                          [testuser4@NixOnVaio 9:29:40 ]
nix (Nix) 2.2.2

$echo $NIX_PATH                                                                                                                [testuser1@NixOnVaio 9:25:51 ]
/home/testuser1/.nix-defexpr/channels:nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos:/nix/var/nix/profiles/per-user/root/channels
[~]
$su testuser4                                                                                                                  [testuser1@NixOnVaio 9:25:56 ]
Password:
[/home/testuser1]
$echo $NIX_PATH                                                                                                         [testuser4@NixOnVaio 9:26:04 ]
nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos:/nix/var/nix/profiles/per-user/root/channels
[/home/testuser1]
$zsh -                                                                                                                  [testuser4@NixOnVaio 9:26:07 ]
[/home/testuser1]
$echo $NIX_PATH                                                                                                         [testuser4@NixOnVaio 9:26:12 ]
nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos:/nix/var/nix/profiles/per-user/root/channels


```

Please let me know if some other info is needed

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68242
