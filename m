From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome forces keyring ssh info into SSH_AUTH_SOCK
Date: Tue, 16 Jun 2015 12:41:53 +0000
Message-ID: <8356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8356
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I deactivated gnome's keyring ssh and gnupg support by adding `--disable-gpg-agent` and `--disable-ssh-agent` to the keyrings configure flags. I also set `services.xserver.startGnuPGAgent=true` and `programs.ssh.startAgent=false` in my `configuration.nix`. I also put the following in my `~/.profile`:

```
# GnuPG agent is used as an SSH agent
export SSH_AUTH_SOCK=~/.gnupg/S.gpg-agent.ssh
```

Still, in Gnome, I have this in a terminal:

```
$ echo $SSH_AUTH_SOCK 
/run/user/1000/keyring/ssh
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8356
