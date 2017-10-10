From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rabbit MQ management UI is not accessing when running with nixos 17.09 + docker 17.09
Date: Tue, 10 Oct 2017 15:58:28 +0000
Message-ID: <30289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30289
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When running `rabbitmq:3.6.12-management` docker image in single-noded swarm cluster, it is impossible to connect to management UI through exposed port.

This behavior started to show up on latest nixos 17.09 with latest docker 17.09. The following combinations were also tested:

* `nixos 17.09` - `docker 17.09` - **not working**
* `nixos 17.09` - `docker 17.06` - **not working**
* `nixos 17.09` - `docker 17.03` (from `nixos-17.03` channel) - **not working**
* `nixos 17.03` - `docker 17.03` - **works as expected**

### Steps to reproduce

```bash
$ docker swarm init
$ docker network create ci -d overlay
$ docker service create --name rabbit --network ci -p 15672:15672 rabbitmq:3.6.12-management
```

Now, if to open [http://127.0.0.1:15672/](http://127.0.0.1:15672/) in a browser it will never show anything and spinner will go crazy forever.

## Technical details

* System: 17.09.1547.2231575a7d (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 17.09.1547.2231575a7d
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30289
