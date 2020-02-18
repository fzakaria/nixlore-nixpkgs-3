From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_SSHOPTS not passed properly to nix-build in nixos-rebuild.sh
Date: Tue, 18 Feb 2020 19:51:17 +0000
Message-ID: <80142.c587739574@nixpkgs.nixlore.dev>
In-Reply-To: <80142@nixpkgs.nixlore.dev>
References: <80142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80142#issuecomment-587739574
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try
>
> ```
> nix-build '<nixpkgs/nixos>' -A system \
>   --option extra-binary-caches ssh://nix-ssh@server \
>   --option builders ssh://nix-ssh@server \
>   -j 0
> ```
>
> with your NIX_SSHOPTS hook?

This works fine, just as expected. In fact my current workaround is a snippet of bash doing
```bash
export NIX_SSHOPTS="-i /root/.ssh/id_nix_store -o ServerAliveInterval=15 -o ServerAliveCountMax=3000 -o IPQoS=throughput"

nix-channel --update
nix build  --no-link '(with import <nixpkgs/nixos> { }; system)' --option extra-binary-caches ssh://nix-ssh@server
nixos-rebuild switch
```
> For me, NIX_SSHOPTS doesn't work at all. What works, is setting ssh host in `/etc/ssh/ssh_config`:

did you mean `/root/.ssh/ssh_config`?

> ```
> Host remote_host
>   IdentityFile /root/.ssh/private.key
>   User your_user
> ```
Well that didn't make a difference. On the server I still see:
```
Feb 18 --:--:-- server sshd[2767]: Connection from 192.168.XXX.XXX port 36508 on 192.168.YYY.YYY port 22
Feb 18 --:--:-- server sshd[2767]: error: PAM: Authentication failure for nix-ssh from 192.168.XXX.XXX
Feb 18 --:--:-- server sshd[2767]: Failed keyboard-interactive/pam for nix-ssh from 192.168.XXX.XXX port 36508 ssh2
Feb 18 --:--:-- server sshd[2767]: Connection closed by authenticating user nix-ssh 192.168.XXX.XXX port 36508 [preauth]
```
but when calling `nix-build` directly I can observe
```
Feb 18 --:--:-- server sshd[2842]: Connection from 192.168.XXX.XXX port 36534 on 192.168.YYY.YYY port 22
Feb 18 --:--:-- server sshd[2842]: Accepted key ED25519 SHA256:xxxxxxxx found at /etc/ssh/authorized_keys.d/nix-ssh:2
Feb 18 --:--:-- server sshd[2842]: Postponed publickey for nix-ssh from 192.168.XXX.XXX port 36534 ssh2 [preauth]
Feb 18 --:--:-- server sshd[2842]: Accepted key ED25519 SHA256:xxxxxxxx found at /etc/ssh/authorized_keys.d/nix-ssh:2
Feb 18 --:--:-- server sshd[2842]: Accepted publickey for nix-ssh from 192.168.XXX.XXX port 36534 ssh2: ED25519 SHA256:xxxxxxxx
Feb 18 --:--:-- server sshd[2842]: pam_unix(sshd:session): session opened for user nix-ssh by (uid=0)
Feb 18 --:--:-- server sshd[2842]: User child is on pid 2850
```
Both machines on 19.09-stable and up-to-date (well, for testing this is let the client fall behind a few days).
