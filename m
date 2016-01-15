From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use nix-env from regular user
Date: Fri, 15 Jan 2016 07:52:00 +0000
Message-ID: <12399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12399
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like #5713, I was unable to install packages from my limited user. However, I am using Bash, not zsh. My NixOS version is `15.09.911.53286a8 (Dingo)`.
```
[sven@nixos:~]$ nix-env -i openttd
error: Nix database directory ���/nix/var/nix/db��� is not writable: Permission denied
```
(Ignore the mojibake, I'm having some trouble with my local shell - this is in an SSH session.)

I followed the suggested workaround by specifying `export NIX_REMOTE=daemon`, which worked. I also attempted to set `programs.bash.enable = true;`, which resulted in this message after a rebuild:
```
warning: The option `programs.bash.enable' defined in your configuration no longer has any effect; please remove it.
```
However, no `.bashrc`, `.bash_profile` or `.profile` was generated for my user _at all_, with or without the setting. The following is my `extraUsers` configuration in `/etc/nixos/configuration.nix`:
``` nix
  users.extraUsers.sven = {
    isNormalUser = true;
    uid = 1000;
    openssh.authorizedKeys.keys = ["<snip>"];
  };
```
Is there something I'm missing here, or is this actually a bug?

EDIT: To clarify, I've SSH'ed in as root, and did `su sven` to drop down to the user.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12399
