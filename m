From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: basic.target reached before home directory is mounted with dm-crypt
Date: Fri, 07 Jun 2019 07:25:08 +0000
Message-ID: <62814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62814
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Similar to #12281 but not quite.

Assume you have something that runs before ```basic.target``` but requires files from $HOME which is mounted during login from a dm-crypt volume (example: systemd-tmpfiles-setup from #62813).

The problem is that ```basic.target``` is reached *before* $HOME is mounted and thus before the configuration files are available.

### Steps to reproduce

1. Apply #62813 
2. Have a machine with $HOME mounted using pam-mount during login from a dm-crypt volume
3. Stick the following into ```$HOME/.config/user-tmpfiles.d/test.conf```: ```d %t/test 0700 - - - -```
4. Log in
5. Notice how ```systemd-tmpfiles-setup.service``` was run but ```/run/user/$(id -u)/test``` is missing
6. Manually try running ```systemd-tmpfiles --user --create --remove --boot```
7. Notice how ```/run/user/$(id -u)/test``` is now present

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.6, NixOS, 19.09.git.aa42aca8104M (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62814
