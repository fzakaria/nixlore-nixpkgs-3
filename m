From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[20.03]_gpgconf_=E2=80=93_gpg-agent.conf_not_respected?=
Date: Thu, 05 Mar 2020 01:06:13 +0000
Message-ID: <81784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81784
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 20.03 beta, it is possible to configure gpg-agent as follows:
```
programs.gnupg.agent = {
  enable = true;
  enableSSHSupport = true;
}
```
 
However some configuration options, e.g. `default-cache-ttl`, are not available. Normally these would be placed in `~/.gnupg/gpg-agent.conf`, but as far as I can tell these are no longer respected as they were in NixOS 19.09.

**To Reproduce**
Steps to reproduce the behavior:
1. Add `programs.gnupg.agent.enable = true` to `configuration.nix` on NixOS 20.03 beta.
2. Place additional options in `~/.gnupg/gpg-agent.conf`.
3. Reboot to ensure everything has been refreshed.
4. Invoke `gpgconf` to see configuration options.

At this point something is clearly wrong, because the `pinentry` entry emitted by `gpgconf` is `/nix/store/2qi2pgxjvlkkxchrp3hsdkxn77szd60a-gnupg-2.2.19/bin/pinentry`, which does not exist in my filesystem.

5. Invoke `gpgconf --list-options gpg-agent`

Here, I'd expect the options to respect my `gpg-agent.conf`, but instead options like `default-cache-ttl` are set to their defaults.

What is the right way to set `default-cache-ttl` on NixOS 20.03 beta?

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.21, NixOS, 20.03beta-436.43ab8e86ca6 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixpkgs-20.03beta-436.43ab8e86ca6"`
 - channels(matt): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81784
