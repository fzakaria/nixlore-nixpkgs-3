From: "abhi18av" <abhi18av@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to use the docker daemon
Date: Sun, 23 Sep 2018 01:46:47 +0000
Message-ID: <47201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47201
X-GitHub-Login: abhi18av
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Here' the output of the `docker pull` command

```
[root@emilynabhinav:~]# sudo docker pull postgres
Using default tag: latest
Warning: failed to get default registry endpoint from daemon (Cannot connect to the Docker daemon at unix:///var/run/docker.sock. Is the docker daemon running?). Using system default: https://index.docker.io/v1/
Cannot connect to the Docker daemon at unix:///var/run/docker.sock. Is the docker daemon running?

```

And the output of `systemd` command

```
[root@emilynabhinav:~]# sudo systemctl start docker
Failed to start docker.service: Unit docker.service not found.


```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
[root@emilynabhinav:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.03.132610.49a6964a425 (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.03.133245.d16a7abceb7, nixpkgs-19.03pre153155.93408aecc4a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`



```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47201
