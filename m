From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/containers: add unprivileged option
Date: Fri, 23 Aug 2019 11:29:39 +0000
Message-ID: <67336.c524280946@nixpkgs.nixlore.dev>
In-Reply-To: <67336@nixpkgs.nixlore.dev>
References: <67336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67336#issuecomment-524280946
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Here are some errors we should address before merging this. Any input is welcomed :)

nscd.service inside unprivileged container fails with:

```
nscd.service: Failed to set up mount namespacing; Operation not permitted
nscd.service: Failed at step NAMESPACE spawning
```

Starting/reloading container results in the the following log output:

```
machine# [   24.515687] container webserver[809]: running activation script...
machine# [   24.661600] container webserver[809]: setting up /etc...
machine# [   24.858055] container webserver[809]: install: cannot change permissions of '/nix/var/nix/temproots': No such file or directory
machine# [   24.861177] container webserver[809]: install: cannot change permissions of '/nix/var/nix/userpool': No such file or directory
machine# [   24.863719] container webserver[809]: install: cannot create directory '/nix/var/log': Permission denied
machine# [   24.871737] container webserver[809]: Activation script snippet 'nix' failed (1)
machine# [   24.888967] container webserver[809]: mount: /dev: permission denied.
machine# [   24.905158] container webserver[809]: mount: /dev/pts: permission denied.
machine# [   24.925329] container webserver[809]: mount: /dev/shm: permission denied.
machine# [   24.951388] container webserver[809]: mount: /run: permission denied.
machine# [   24.988424] container webserver[809]: Activation script snippet 'specialfs' failed (32)
```

Those errors do not seem critical since I've been successfully running and reloading unprivileged containers for more than half a year now. My understanding is that we should just skip the mount step when running inside a container.
