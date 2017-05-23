From: "ravloony" <ravloony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker-compose suddenly needs sudo
Date: Tue, 23 May 2017 14:53:13 +0000
Message-ID: <26023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26023
X-GitHub-Login: ravloony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
docker-compose suddenly needs sudo

If I do not prefix docker-compose with sudo, it returns:

```
ERROR: Couldn't connect to Docker daemon at http+docker://localunixsocket - is it running?

If it's at a non-standard location, specify the URL with the DOCKER_HOST environment variable.

```

The socket is fine:
```
# ls -al /var/run/docker.sock 
srw-rw---- 1 root docker 0 May 23 16:43 /var/run/docker.sock

```

We have make scripts that use docker-compose, so this is an issue because prefixing them with sudo will pollute the dev directory with root files.

### Steps to reproduce

- System is up to date with `nixos-rebuild switch`
- in `/etc/nixos/configuration.nix`, `virtualisation.docker.enable = true;`
- The computer crashed (was sleeping, ran out of battery) once.
- As far as I know, nothing else changed.

## Technical details

* System: 17.09pre107265.0afb6d789c (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: "17.09pre107265.0afb6d789c"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26023
