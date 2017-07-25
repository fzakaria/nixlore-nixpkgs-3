From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docker service does not start
Date: Tue, 25 Jul 2017 11:28:37 +0000
Message-ID: <27637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27637
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The docker system service does not start.

### Steps to reproduce

enable dockerd in `/etc/nixos/configuration.nix`:
```
  virtualisation.docker.enable = true;
  virtualisation.docker.enableOnBoot = true;
```

## Technical details

* System: 17.03.1596.8d9c8383f9 (Gorilla)
* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs version: 17.03.1596.8d9c8383f9
* Sandboxing enabled: yes

```
$ systemctl status docker
Jul 25 13:06:30  dockerd[1827]: time="2017-07-25T13:06:30.534340339+02:00" level=warning msg="failed to retrieve docker-runc version: unknown output f
Jul 25 13:06:30  dockerd[1827]: time="2017-07-25T13:06:30.535121447+02:00" level=warning msg="failed to retrieve docker-init version: unknown output f
Jul 25 13:06:30  dockerd[1827]: time="2017-07-25T13:06:30.535394749+02:00" level=fatal msg="Error creating cluster component: --live-restore daemon co
Jul 25 13:06:30  systemd[1]: docker.service: Main process exited, code=exited, status=1/FAILURE
Jul 25 13:06:30  systemd[1]: Failed to start Docker Application Container Engine.
Jul 25 13:06:30  systemd[1]: docker.service: Unit entered failed state.
Jul 25 13:06:30  systemd[1]: docker.service: Failed with result 'exit-code'.
Jul 25 13:06:30  systemd[1]: docker.service: Start request repeated too quickly.
Jul 25 13:06:30  systemd[1]: Failed to start Docker Application Container Engine.
Jul 25 13:06:30  systemd[1]: docker.service: Failed with result 'exit-code'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27637
