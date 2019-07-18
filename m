From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KMail/Akonadi major memory leak and CPU usage in NixOS 19.03
Date: Thu, 18 Jul 2019 10:46:26 +0000
Message-ID: <65019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65019
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When running an up-to-date NixOS 19.03 (current stable), KMail/Akonadi starts and never stops eating up a huge amount of CPU, leaks memory and eventually stops showing e-mails, but the “loading e-mail” page.

This may be related to https://bugs.kde.org/show_bug.cgi?id=397316 and/or the bugs and patches referenced therein.

### Steps to reproduce

0. (be on stable)
1. install kmail and make sure you have an IMAP resource connected to it
2. open kmail and wait for a minute or two

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.59, NixOS, 19.03.173147.77295b0bd26 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173147.77295b0bd26"`
 - channels(hook): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65019
