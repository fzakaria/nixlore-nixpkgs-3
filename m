From: "bbc2" <bbc2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fish: Could not set up terminal
Date: Wed, 28 Feb 2018 22:56:20 +0000
Message-ID: <36146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36146
X-GitHub-Login: bbc2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After logging into my host via SSH, I get the following output despite `rxvt_unicode.terminfo` being installed system-wide:
```
<W> fish: Could not set up terminal.
<W> fish: TERM environment variable set to 'rxvt-unicode-256color'.
<W> fish: Check that this terminal type is supported on this system.
<W> fish: Using fallback terminal type 'ansi'.
Welcome to fish, the friendly interactive shell
```
Subsequent invocations of fish (`fish`, `sudo -s`) are not affected unless `rxvt_unicode.terminfo` is removed (in which case the warning appears twice instead of once on initial SSH login).

### Steps to reproduce

Use the following configuration:
```
users.extraUsers.<username> = {
  shell = pkgs.fish;
  [...]
};
environment.systemPackages = with pkgs; [
  rxvt_unicode.terminfo
];
programs.fish.enable = true;
```
Then, connect to the machine using SSH from `urxvt` (rxvt-unicode) or `termite`.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.84, NixOS, 17.09.3094.211309626af (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3094.211309626af"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36146
