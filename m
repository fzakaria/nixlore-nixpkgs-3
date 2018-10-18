From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfs not starting
Date: Thu, 18 Oct 2018 20:30:25 +0000
Message-ID: <31084.c431151383@nixpkgs.nixlore.dev>
In-Reply-To: <31084@nixpkgs.nixlore.dev>
References: <31084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31084#issuecomment-431151383
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aaaaand can reproduce.

```
● ipfs.service - IPFS Daemon
   Loaded: loaded (/nix/store/3cbnw5pwyzz3817x4cjhk54f7lzjx0kx-unit-ipfs.service/ipfs.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Thu 2018-10-18 22:27:12 CEST; 2min 19s ago
  Process: 30303 ExecStartPre=/nix/store/gwgjpzjxay7sajppass4jjcwfiq1bfvy-unit-script-ipfs-pre-start (code=exited, status=1/FAILURE)

Okt 18 22:27:12 lucy systemd[1]: ipfs.service: Service RestartSec=1s expired, scheduling restart.
Okt 18 22:27:12 lucy systemd[1]: ipfs.service: Scheduled restart job, restart counter is at 5.
Okt 18 22:27:12 lucy systemd[1]: Stopped IPFS Daemon.
Okt 18 22:27:12 lucy systemd[1]: ipfs.service: Start request repeated too quickly.
Okt 18 22:27:12 lucy systemd[1]: ipfs.service: Failed with result 'exit-code'.
Okt 18 22:27:12 lucy systemd[1]: Failed to start IPFS Daemon.
```

after `nixos-rebuild switch` with the generation from ~2hours ago.

```
ipfs version 0.4.17
```
