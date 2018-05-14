From: "amckinlay" <amckinlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpg does not have fallback non-graphical pinentry on macOS
Date: Mon, 14 May 2018 23:23:37 +0000
Message-ID: <40528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40528
X-GitHub-Login: amckinlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Without configuration, any gpg command that requires pinentry fails either explicitly or silently when invoked from a non-graphical session.

E.g., if logged in both via SSH and a local graphical session, invoking gpg through SSH appears to hang while waiting for a graphical pinentry dialogue displayed in the other session. It is not apparent to the SSH user what is happening at first, since the user might not be in physical proximity to the remote machine, or the user's graphical session is in the background (i.e., fast user switching).

E.g., if logged in only via SSH, gpg explicitly fails with `error sending to agent: No pinentry`.

gpg should ship with a textual pinentry fallback by default.

### Steps to reproduce

(over SSH)
```
someones-imac:~ someone$ gpg --import secret.asc
gpg: directory '/Users/someone/.gnupg' created
gpg: keybox '/Users/someone/.gnupg/pubring.kbx' created
gpg: /Users/someone/.gnupg/trustdb.gpg: trustdb created
gpg: key 7F0E3A2FA4778096: public key "Sir Example <example@example.com>" imported
^C
gpg: signal Interrupt caught ... exiting

```
## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.5.0, macOS 10.13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixpkgs-18.09pre139198.9d0b6b9dfc9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40528
