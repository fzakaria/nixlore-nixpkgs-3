From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to disable gnome-keyring
Date: Fri, 24 Apr 2015 04:54:59 +0000
Message-ID: <7533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7533
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've set `services.gnome3.gnome-keyring.enable = false` in my configuration.nix, but gnome-keyring is still starting.

```
$ echo $SSH_AUTH_SOCK
/run/user/1000/keyring/ssh
$ ps aux | grep keyring
svend      944  0.0  0.0 228932  5972 ?        Sl   Apr21   0:00 /nix/store/z74h2j5zrcf9b8xlwxjd7avg206dlggx-gnome-keyring-3.12.2/bin/.gnome-keyring-daemon-wrapped --daemonize
svend     2182  0.0  0.0 228932  6096 ?        Sl   Apr21   0:00 /nix/store/z74h2j5zrcf9b8xlwxjd7avg206dlggx-gnome-keyring-3.12.2/bin/.gnome-keyring-daemon-wrapped --daemonize
svend     3491  0.0  0.0 523884  6612 ?        SLl  Apr21   0:00 /nix/store/z74h2j5zrcf9b8xlwxjd7avg206dlggx-gnome-keyring-3.12.2/bin/.gnome-keyring-daemon-wrapped --daemonize
svend    10078  0.0  0.0 112724  2180 pts/2    S+   21:53   0:00 grep keyring
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7533
