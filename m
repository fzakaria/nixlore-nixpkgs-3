From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers with unified cgroup hierarchy are broken on 18.09
Date: Sun, 21 Oct 2018 10:55:26 +0000
Message-ID: <48749.c431658922@nixpkgs.nixlore.dev>
In-Reply-To: <48749@nixpkgs.nixlore.dev>
References: <48749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48749#issuecomment-431658922
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp Thank a lot for looking into this issue!

I just reproduced this issue on my laptop, here is a configuration that I added:
```
  boot.kernelParams = [ "systemd.unified_cgroup_hierarchy=1" ];
  containers.test = {
    autoStart = true;
    privateNetwork = true;
    config.services.dhcpd4.enable = true;
  };
```

I also had to restart my machine for `kernelParams` to take effect of course.

With this I'm seeing this errors in journal:

```
Failed to stop machine scope: Transaction is destructive.
```
together with already mentioned:
```
Oct 21 12:49:46 laptop systemd[4696]: container@test.service: Failed to attach to cgroup /system.slice/system-container.slice/container@test.service: Device or resource busy
Oct 21 12:49:46 laptop systemd[4696]: container@test.service: Failed at step CGROUP spawning /nix/store/vysanfmsmsdz9lpw7rv740aq5nc60g15-unit-script-container_test-post-start: Device or resource busy
```
