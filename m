From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers: reload fails with user namespace enabled
Date: Fri, 08 Mar 2019 22:35:56 +0000
Message-ID: <57087.c471100002@nixpkgs.nixlore.dev>
In-Reply-To: <57087@nixpkgs.nixlore.dev>
References: <57087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57087#issuecomment-471100002
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further tests shows that adding `-U` argument to nsenter indeed fixes the original error, but the container still can't reload configuration with these errors in journalctl:

```
Mar 08 23:05:56 server systemd[1]: Reloading Container 'test'.
Mar 08 23:05:56 server container test[18863]: WARNING: bad ownership on /nix/var/nix/profiles/per-user/, should be 0
Mar 08 23:05:56 server container test[18863]: activating the configuration...
Mar 08 23:05:56 server container test[18863]: setting up /etc...
Mar 08 23:05:56 server container test[18863]: mount: /dev: permission denied.
Mar 08 23:05:56 server container test[18863]: mount: /dev/pts: permission denied.
Mar 08 23:05:56 server container test[18863]: mount: /dev/shm: permission denied.
Mar 08 23:05:56 server container test[18863]: mount: /proc: permission denied.
Mar 08 23:05:56 server container test[18863]: mount: /run: permission denied.
Mar 08 23:05:56 server container test[18863]: mount: /run/keys: permission denied.
Mar 08 23:05:56 server container test[18863]: mount: /run/wrappers: permission denied.
Mar 08 23:05:56 server container test[18863]: Activation script snippet 'specialfs' failed (32)
Mar 08 23:05:56 server container test[18863]: chmod: changing permissions of '/var/empty': Operation not permitted
Mar 08 23:05:56 server container test[18863]: chown: changing ownership of '/var/empty': Operation not permitted
Mar 08 23:05:56 server container test[18863]: Activation script snippet 'var' failed (1)
Mar 08 23:05:57 server container test[18863]: ln: failed to create symbolic link '/nix/var/nix/gcroots/current-system': Permission denied
Mar 08 23:05:57 server container test[18863]: setting up tmpfiles
Mar 08 23:05:57 server systemd[1]: container@test.service: Control process exited, code=exited status=2
```

The reason for these errors, I think, I that /nix has owner `nobody:nogroup` inside the container (because of user namespace). Manually stopping and starting the container works as expected though.

Here is the code that bind mounts nix store inside the container:

https://github.com/NixOS/nixpkgs/blob/37694c8cc0e9ecab60d06f1d9a2fd0073bcc5fa3/nixos/modules/virtualisation/containers.nix#L123-L132
