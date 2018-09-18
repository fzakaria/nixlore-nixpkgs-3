From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GPG keeps asking for passphrase over and over
Date: Tue, 18 Sep 2018 11:59:21 +0000
Message-ID: <46828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46828
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After bumping my system from `6993f19098f121bb6ba2199896e5b9bcffd3cb9a` to `ad755cc59d4af394f35c0245d370a8a915696f65` this morning, several issues cropped up. This is one of them.

gpg-agent keeps asking to unlock my keys over and over instead of caching the unlock for the configured amount of time.

### Steps to reproduce
Rebuild your system on `ad755cc59d4af394f35c0245d370a8a915696f65`, then try to use gpg a few times to test passphrase cache.

gpg-agent.conf
```
❯ cat ~/.gnupg/gpg-agent.conf
default-cache-ttl 86400
default-cache-ttl-ssh 86400
max-cache-ttl 86400
max-cache-ttl-ssh 86400
write-env-file
enable-ssh-support
no-grab
display :0
```

## Technical details

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.7, NixOS, 19.03.git.ad755cc (Koi)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos"`
 - channels(chris): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46828
