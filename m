From: "derchrisuk" <derchrisuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker service does not start
Date: Wed, 26 Jul 2017 13:08:03 +0000
Message-ID: <27637.c318047829@nixpkgs.nixlore.dev>
In-Reply-To: <27637@nixpkgs.nixlore.dev>
References: <27637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27637#issuecomment-318047829
X-GitHub-Login: derchrisuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same setup, and mine is working

`$ docker --version
Docker version 17.03.2-ce, build f5ec1e2`

```
$ systemctl status docker
● docker.service - Docker Application Container Engine
   Loaded: loaded (/nix/store/k8ima2plk116izaykv9if1x7zl2ypacr-docker-17.03.2-ce/etc/systemd/system/docker.service; enabled; vendor preset: enabled)
  Drop-In: /nix/store/gzrjrhbnb621z90vzqx873k5yf2lin3s-system-units/docker.service.d
           └─overrides.conf
   Active: active (running) since Wed 2017-07-26 11:02:56 CEST; 4h 2min ago
     Docs: https://docs.docker.com
 Main PID: 2438 (dockerd)
    Tasks: 22 (limit: 4915)
   Memory: 37.5M
      CPU: 22.497s
   CGroup: /system.slice/docker.service
           ├─2438 /nix/store/k8ima2plk116izaykv9if1x7zl2ypacr-docker-17.03.2-ce/libexec/docker/dockerd --group=docker --host=fd:// --log-driver=journald --storage-driver=devicemapper --live-restore
           └─2560 docker-containerd -l unix:///var/run/docker/libcontainerd/docker-containerd.sock --metrics-interval=0 --start-timeout 2m --state-dir /var/run/docker/libcontainerd/containerd --shim docker-containerd-shim --runtime docker-runc
```

@vandenoever do you have any docker containers which might trigger this?
