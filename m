From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: make systemd create /run directory for us
Date: Fri, 03 Aug 2018 23:26:43 +0000
Message-ID: <44392.c410400580@nixpkgs.nixlore.dev>
In-Reply-To: <44392@nixpkgs.nixlore.dev>
References: <44392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44392#issuecomment-410400580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44392&attempt_id=3f7f635b-4e40-42a1-b2de-08919232a6e5)

Attempted: tests.graphite

Partial log (click to expand)
```
one: running command: systemctl --no-pager show "graphiteWeb.service"
one: exit status 0
error: unit ‘graphiteWeb.service’ reached state ‘failed’
unit ‘graphiteWeb.service’ reached state ‘failed’
cleaning up
killing one (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/9ls32bvbzfhhrnzd8m04w1k99q6kfl4i-vm-test-run-graphite.drv' failed with exit code 255
error: build of '/nix/store/9ls32bvbzfhhrnzd8m04w1k99q6kfl4i-vm-test-run-graphite.drv' failed
```
