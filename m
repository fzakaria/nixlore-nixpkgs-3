From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rabbit MQ management UI is not accessing when running with nixos 17.09 + docker 17.09
Date: Wed, 11 Oct 2017 08:43:05 +0000
Message-ID: <30289.c335737356@nixpkgs.nixlore.dev>
In-Reply-To: <30289@nixpkgs.nixlore.dev>
References: <30289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30289#issuecomment-335737356
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the result of `journalctl -xe | grep dockerd`:

```
level=info msg="libcontainerd: new containerd process, pid: 940"
level=info msg="[graphdriver] using prior storage driver: overlay2"
level=info msg="Graph migration to content-addressability took 0.00 seconds"
level=warning msg="Your kernel does not support cgroup cfs period"
level=warning msg="Your kernel does not support cgroup cfs quotas"
level=warning msg="Your kernel does not support cgroup rt period"
level=warning msg="Your kernel does not support cgroup rt runtime"
level=info msg="Loading containers: start."
level=info msg="Default bridge (docker0) is assigned with an IP address 172.17.0.0/16. Daemon option --bip can be used to set a preferred IP address"
level=info msg="Loading containers: done."
level=warning msg="failed to retrieve docker-runc version: unknown output format: runc version 1.0.0-rc4+dev spec: 1.0.0"
level=info msg="Docker daemon" commit=afdb6d44a80f777069885a9ee0e0f86cf841b1bb graphdriver(s)=overlay2 version=17.09.0-ce
level=info msg="Daemon has completed initialization"
level=info msg="API listen on 0.0.0.0:2375"
level=info msg="API listen on /var/run/docker.sock"
level=info msg="Processing signal 'terminated'"
level=info msg="stopping containerd after receiving terminated"
```

So, a bunch of warnings:

* **Your kernel does not support cgroup cfs period**
* **Your kernel does not support cgroup cfs quotas**
* **Your kernel does not support cgroup rt period**
* **Your kernel does not support cgroup rt runtime**
* **failed to retrieve docker-runc version: unknown output format: runc version 1.0.0-rc4+dev spec: 1.0.0**

Are those critical? Can it be the reason for such strange behavior?
