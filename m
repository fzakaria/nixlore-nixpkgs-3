From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Port tests to Python
Date: Fri, 08 Nov 2019 07:40:08 +0000
Message-ID: <72935.r313955348@nixpkgs.nixlore.dev>
In-Reply-To: <72935@nixpkgs.nixlore.dev>
References: <72935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72935#pullrequestreview-313955348
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cadvisor failed for me:
```
builder for '/nix/store/v36812mciwfpddsbkkk49ysv2g1x9kfm-vm-test-run-cadvisor.drv' failed with exit code 1; last 10 log lines:
  machine # [  646.651689] systemd[1]: cadvisor.service: Failed with result 'timeout'.
  machine # [  646.677454] systemd[1]: Failed to start cadvisor.service.
  machine # [  646.696165] systemd[1]: cadvisor.service: Consumed 1min 6.085s CPU time, received 3.0K IP traffic, sent 4.5K IP traffic.
  machine # [  646.734438] systemd[1]: Reached target Multi-User System.
  machine # [  646.778982] systemd[1]: Startup finished in 1min 22.803s (kernel) + 9min 23.250s (userspace) = 10min 46.053s.
  error: unit "cadvisor.service" reached state "failed"
  cleaning up
  killing influxdb (pid 9)
  killing machine (pid 20)
  (0.10 seconds)
[247 built (1 failed), 45 copied (635.3 MiB), 133.4 MiB DL]
error: build of '/nix/store/v36812mciwfpddsbkkk49ysv2g1x9kfm-vm-test-run-cadvisor.drv' failed
```
