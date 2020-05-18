From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_[20.03]_ansible:_v2.9.2_=E2=86=92_v2.9.9,_v2.8.?= =?utf-8?q?11_=E2=86=92_v2.8.12,_v2.7.17_=E2=86=92_v2.7.18,_mark_v2.6_as_i?= =?utf-8?q?nsecure?=
Date: Mon, 18 May 2020 00:25:27 +0000
Message-ID: <88038.c629886028@nixpkgs.nixlore.dev>
In-Reply-To: <88038@nixpkgs.nixlore.dev>
References: <88038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88038#issuecomment-629886028
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One remaining issue is that the "Known issues" message for `ansible_2_6` references the wrong ansible version (v2.9.9).

```
❯ nix-build -A ansible_2_6
error: Package ‘python3.7-ansible-2.9.9’ in /home/hexa/git/nixos/release-20.03/pkgs/tools/admin/ansible/default.nix:30 is marked as insecure, refusing to evaluate.


Known issues:
 - Ansible 2.6 is End-of-Life since 2019/11/06 and affected by multiple CVEs.

You can install it anyway by whitelisting this package, using the
following methods:

a) for `nixos-rebuild` you can add ‘python3.7-ansible-2.9.9’ to
   `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
   like so:

     {
       nixpkgs.config.permittedInsecurePackages = [
         "python3.7-ansible-2.9.9"
       ];
     }

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
‘python3.7-ansible-2.9.9’ to `permittedInsecurePackages` in
~/.config/nixpkgs/config.nix, like so:

     {
       permittedInsecurePackages = [
         "python3.7-ansible-2.9.9"
       ];
     }


(use '--show-trace' to show detailed location information)
```
