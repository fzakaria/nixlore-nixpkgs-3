From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: screen killed on logout
Date: Mon, 26 Feb 2018 03:48:49 +0000
Message-ID: <35608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35608
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce

Connect via ssh, start a screen session, detach it.  Exit ssh session.  In systemd journal:

```
Feb 25 21:40:46 alpha systemd[1]: session-2.scope: Killing process 2796 (screen) with signal SIGTERM.
```

Reconnect via ssh and `screen -RD` starts a new session, the old one is indeed gone.

This began happening when updating from 9b25b9347d9 to 1bf7dfaabea (on `nixos-unstable`).

Among other things that contains an update to systemd (from 234 to 237, eb862c48ddc288243c5447e8decc623b10ef165c).  Nothing in the release notes for those couple of versions looks immediately suspicious to me, but I'm far from a systemd expert.

I've only gotten through one step of bisecting so far, but I'll keep this updated as I go.

```
git bisect good 66b2d84b83a79781c1999849ce9c0f12342ec6ea
git bisect bad 53d274c1818bc6af30bb925476d178cfbddc8a12
git bisect bad 2b851d14d9f7fa09120a407fecf3a81cea12bebe
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.81, NixOS, 18.03.git.2b851d1 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-16.03.1299.a8e0739"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

(That 16.03 channel is an artifact of the way I manage my nixpkgs git checkout, the commits mentioned above are correct.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35608
