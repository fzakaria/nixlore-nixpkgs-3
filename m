From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/certmgr: Fix file permissions
Date: Mon, 13 Jan 2020 15:30:25 +0000
Message-ID: <77540.r341926793@nixpkgs.nixlore.dev>
In-Reply-To: <77540@nixpkgs.nixlore.dev>
References: <77540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77540#pullrequestreview-341926793
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
confirmed test is broken on master:

```
machine # [  160.289132] systemd[1]: Failed to start Nginx Web Server.
error: unit "nginx.service" reached state "failed"
cleaning up
killing machine (pid 9)
(0.00 seconds)
builder for '/nix/store/3b23rc9iqglir3kbq1rs3plagr0ffx05-vm-test-run-certmgr-systemd.drv' failed with exit code 1
error: build of '/nix/store/3b23rc9iqglir3kbq1rs3plagr0ffx05-vm-test-run-certmgr-systemd.drv' failed
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
