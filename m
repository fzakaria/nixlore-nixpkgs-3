From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers with unified cgroup hierarchy are broken on 18.09
Date: Sun, 21 Oct 2018 11:30:50 +0000
Message-ID: <48749.c431661190@nixpkgs.nixlore.dev>
In-Reply-To: <48749@nixpkgs.nixlore.dev>
References: <48749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48749#issuecomment-431661190
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a minimal configuration example:

```
  boot.kernelParams = [ "systemd.unified_cgroup_hierarchy=1" ];
  containers.test.config.networking.hosts = {"0.0.0.0" = [ "test" ]; };
```

Since `autoStart` now defaults to `false`, to get an error I execute `$ sudo nixos-container start test` or `sudo systemctl start container@test`
