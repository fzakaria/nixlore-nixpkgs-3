From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Preserving gpg-agent between user and sudo invocations
Date: Sun, 17 Mar 2019 05:59:12 +0000
Message-ID: <57779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57779
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If you use `programs.gnupg.agent.enable = true;` in your configuration.nix, this enables a supervised gpg-agent that is run within systemd. However when using `gpg` under `sudo`or `sudo -E`, the `gpg-agent` managed by systemd is ignored, and instead new gpg-agents are used. I want to be able to share the same gpg-agent whether running commands under sudo or without sudo.

### Steps to reproduce

The `programs.gnupg.agent.enable = true;` runs a systemd managed gpg-agent.

```sh
systemctl --user status gpg-agent
```

This will mean that the `gpg-agent` launched will put socket files in the `/run/user/UID/gnupg` directories. See this by doing:

```
> gpgconf --list-dirs
sysconfdir:/nix/store/rk6df3iamxmiywq9rlqy72fhvwqhk1qk-gnupg-2.2.11/etc/gnupg
bindir:/nix/store/rk6df3iamxmiywq9rlqy72fhvwqhk1qk-gnupg-2.2.11/bin
libexecdir:/nix/store/rk6df3iamxmiywq9rlqy72fhvwqhk1qk-gnupg-2.2.11/libexec
libdir:/nix/store/rk6df3iamxmiywq9rlqy72fhvwqhk1qk-gnupg-2.2.11/lib/gnupg
datadir:/nix/store/rk6df3iamxmiywq9rlqy72fhvwqhk1qk-gnupg-2.2.11/share/gnupg
localedir:/nix/store/rk6df3iamxmiywq9rlqy72fhvwqhk1qk-gnupg-2.2.11/share/locale
socketdir:/run/user/1000/gnupg
dirmngr-socket:/run/user/1000/gnupg/S.dirmngr
agent-ssh-socket:/run/user/1000/gnupg/S.gpg-agent.ssh
agent-extra-socket:/run/user/1000/gnupg/S.gpg-agent.extra
agent-browser-socket:/run/user/1000/gnupg/S.gpg-agent.browser
agent-socket:/run/user/1000/gnupg/S.gpg-agent
homedir:/home/cmcdragonkai/.gnupg
```

This is good. However now try this:

```
> sudo -E gpgconf --list-dirs
sysconfdir:/nix/store/rk6df3iamxmiywq9rlqy72fhvwqhk1qk-gnupg-2.2.11/etc/gnupg
bindir:/nix/store/rk6df3iamxmiywq9rlqy72fhvwqhk1qk-gnupg-2.2.11/bin
libexecdir:/nix/store/rk6df3iamxmiywq9rlqy72fhvwqhk1qk-gnupg-2.2.11/libexec
libdir:/nix/store/rk6df3iamxmiywq9rlqy72fhvwqhk1qk-gnupg-2.2.11/lib/gnupg
datadir:/nix/store/rk6df3iamxmiywq9rlqy72fhvwqhk1qk-gnupg-2.2.11/share/gnupg
localedir:/nix/store/rk6df3iamxmiywq9rlqy72fhvwqhk1qk-gnupg-2.2.11/share/locale
socketdir:/home/cmcdragonkai/.gnupg
dirmngr-socket:/home/cmcdragonkai/.gnupg/S.dirmngr
agent-ssh-socket:/home/cmcdragonkai/.gnupg/S.gpg-agent.ssh
agent-extra-socket:/home/cmcdragonkai/.gnupg/S.gpg-agent.extra
agent-browser-socket:/home/cmcdragonkai/.gnupg/S.gpg-agent.browser
agent-socket:/home/cmcdragonkai/.gnupg/S.gpg-agent
homedir:/home/cmcdragonkai/.gnupg
```

Or

```
> sudo gpgconf --list-dirs
sysconfdir:/nix/store/rk6df3iamxmiywq9rlqy72fhvwqhk1qk-gnupg-2.2.11/etc/gnupg
bindir:/nix/store/rk6df3iamxmiywq9rlqy72fhvwqhk1qk-gnupg-2.2.11/bin
libexecdir:/nix/store/rk6df3iamxmiywq9rlqy72fhvwqhk1qk-gnupg-2.2.11/libexec
libdir:/nix/store/rk6df3iamxmiywq9rlqy72fhvwqhk1qk-gnupg-2.2.11/lib/gnupg
datadir:/nix/store/rk6df3iamxmiywq9rlqy72fhvwqhk1qk-gnupg-2.2.11/share/gnupg
localedir:/nix/store/rk6df3iamxmiywq9rlqy72fhvwqhk1qk-gnupg-2.2.11/share/locale
socketdir:/root/.gnupg
dirmngr-socket:/root/.gnupg/S.dirmngr
agent-ssh-socket:/root/.gnupg/S.gpg-agent.ssh
agent-extra-socket:/root/.gnupg/S.gpg-agent.extra
agent-browser-socket:/root/.gnupg/S.gpg-agent.browser
agent-socket:/root/.gnupg/S.gpg-agent
homedir:/root/.gnupg
```

The problem is that when running a command with `sudo`, we should try to reuse the same gpg-agent, since we are just elevating our permissions to do something sensitive, we may need to use our gpg keys that exist in our user profile.

I'm not sure, if this can be fixed by inheriting some sort of environment variable that makes gpg look at the same spot as when the user profile is using it.

Furthermore, this also relates to a pinentry problem as well. As the pinentry program only works if the tty is owned by the same user. And the [Arch docs](https://wiki.archlinux.org/index.php/GnuPG#su) say that you need to chown the tty while in sudo mode and then chown back once you exit. I'm not sure how this is meant to be fixed. 

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.19, Matrix Central, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57779
