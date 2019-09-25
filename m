From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/containers: add unprivileged option
Date: Wed, 25 Sep 2019 14:21:40 +0000
Message-ID: <67336.c535046975@nixpkgs.nixlore.dev>
In-Reply-To: <67336@nixpkgs.nixlore.dev>
References: <67336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67336#issuecomment-535046975
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, creating `$root/nix/var/nix` folder fixes nix errors on container startup, but reloading still fails with:

```
machine# [  138.248116] systemd[1]: Reloading Container 'webserver'.
machine# [  138.437982] container webserver[1292]: mkdir: cannot create directory ‘/nix/var/nix/profiles/per-user’: Permission denied
machine# [  138.451486] container webserver[1292]: stat: cannot stat '/nix/var/nix/profiles/per-user/root': No such file or directory
machine# [  138.477357] container webserver[1292]: WARNING: the per-user profile dir /nix/var/nix/profiles/per-user/root should belong to user id 0
machine# [  138.488463] container webserver[1292]: mkdir: cannot create directory ‘/nix/var/nix/gcroots/per-user’: Permission denied
machine# [  138.505600] container webserver[1292]: stat: cannot stat '/nix/var/nix/gcroots/per-user/root': No such file or directory
machine# [  138.531320] container webserver[1292]: WARNING: the per-user gcroots dir /nix/var/nix/gcroots/per-user/root should belong to user id 0
machine# [  138.578720] container webserver[1292]: mkdir: cannot create directory ‘/nix/var/nix/profiles/per-user’: Permission denied
machine# [  138.590044] container webserver[1292]: stat: cannot stat '/nix/var/nix/profiles/per-user/root': No such file or directory
machine# [  138.613625] container webserver[1292]: WARNING: the per-user profile dir /nix/var/nix/profiles/per-user/root should belong to user id 0
machine# [  138.622335] container webserver[1292]: mkdir: cannot create directory ‘/nix/var/nix/gcroots/per-user’: Permission denied
machine# [  138.634071] container webserver[1292]: stat: cannot stat '/nix/var/nix/gcroots/per-user/root': No such file or directory
machine# [  138.657775] container webserver[1292]: WARNING: the per-user gcroots dir /nix/var/nix/gcroots/per-user/root should belong to user id 0
machine# [  139.298607] container webserver[1292]: activating the configuration...
machine# [  139.468912] container webserver[1292]: setting up /etc...
machine# [  139.632658] container webserver[1292]: install: cannot change permissions of ‘/nix/var/nix/gcroots/per-user’: No such file or directory
machine# [  139.634923] container webserver[1292]: install: cannot change permissions of ‘/nix/var/nix/profiles/per-user’: No such file or directory
machine# [  139.637108] container webserver[1292]: install: cannot change permissions of ‘/nix/var/nix/gcroots/tmp’: No such file or directory
machine# [  139.639835] container webserver[1292]: Activation script snippet 'nix' failed (1)
machine# [  140.230131] container webserver[1292]: ln: failed to create symbolic link '/nix/var/nix/gcroots/current-system': Permission denied
machine# [  140.693565] container webserver[1292]: setting up tmpfiles
machine# [  140.854959] systemd[1]: container@webserver.service: Control process exited, code=exited, status=2/INVALIDARGUMENT
machine# [  140.863708] systemd[1]: Reload failed for Container 'webserver'.
```

This is because `/nix/var/nix/{gcroots,profiles}` are not owned by the container's root user. I guess we will have to either chown it, or not mount at all if container is running in unprivileged mode.
