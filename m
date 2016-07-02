From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker service not starting with ZFS storage driver.
Date: Sat, 02 Jul 2016 15:07:05 +0000
Message-ID: <10492.c230106205@nixpkgs.nixlore.dev>
In-Reply-To: <10492@nixpkgs.nixlore.dev>
References: <10492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10492#issuecomment-230106205
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I'm running 16.03 where this issue is supposed to be fixed, but with the following configuration

```
  virtualisation.docker = {
        enable = true;
        storageDriver = "zfs";
        socketActivation = false;
  };
```

I'm running into the same issue where docker is unable to start at boot with the error

```
 docker.service - Docker Application Container Engine
   Loaded: loaded (/nix/store/fp4fbzs420cinjjil9rz01qldw3sbbx7-unit-docker.service/docker.service; bad; vendor preset: enabled)
   Active: failed (Result: exit-code) since Fri 2016-07-01 08:37:09 EDT; 1 day 2h ago
  Process: 1013 ExecStartPost=/nix/store/pfabsn5c9ip6q3awghp3c637154n2ylk-unit-script/bin/docker-post-start (code=exited, status=0/SUCCESS)
  Process: 1012 ExecStart=/nix/store/6g54z15pmgzlrdfqlshzpyhq60k67j63-docker-1.10.3/bin/docker daemon --group=docker --storage-driver=zfs (code=exited, status=1/FAILURE)
 Main PID: 1012 (code=exited, status=1/FAILURE)

Jul 01 08:37:09 nixos systemd[1]: Starting Docker Application Container Engine...
Jul 01 08:37:09 nixos docker[1012]: time="2016-07-01T08:37:09.270574780-04:00" level=fatal msg="Error starting daemon: error initializing graphdriver: prerequisites for driver not satisfied (wrong filesystem?)"
Jul 01 08:37:09 nixos systemd[1]: docker.service: Main process exited, code=exited, status=1/FAILURE
Jul 01 08:37:09 nixos systemd[1]: Failed to start Docker Application Container Engine.
Jul 01 08:37:09 nixos systemd[1]: docker.service: Unit entered failed state.
Jul 01 08:37:09 nixos systemd[1]: docker.service: Failed with result 'exit-code'.
```
