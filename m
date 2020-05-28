From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: Implement hitless reloads
Date: Thu, 28 May 2020 07:41:57 +0000
Message-ID: <89012.c635171869@nixpkgs.nixlore.dev>
In-Reply-To: <89012@nixpkgs.nixlore.dev>
References: <89012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89012#issuecomment-635171869
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I tried to get it working with `notify` first, but ran into trouble since systemd only expects the process started by `ExecReload` to send a message or signal to the main process and exit, not actually replace the main process. The upstream unit file implements reloads by sending the `SIGUSR2` signal to the main process, which should work fine on FHS, but since we don't replace either the binary or configuration, reexecing isn't good enough - we need to replace the process by starting the new binary in `ExecReload`. This behavior is only possible with `forking`, it seems, since systemd checks the `PIDFile` to learn the main process PID even after a reload.
