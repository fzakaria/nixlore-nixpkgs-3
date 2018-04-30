From: "chekoopa" <chekoopa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox network service is broken?
Date: Mon, 30 Apr 2018 05:05:41 +0000
Message-ID: <39609.c385314023@nixpkgs.nixlore.dev>
In-Reply-To: <39609@nixpkgs.nixlore.dev>
References: <39609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39609#issuecomment-385314023
X-GitHub-Login: chekoopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil You mean, switching channel to 18.03? Gonna try it, when I get off mobile network.

Again, it's a generation-independent issue. Maybe 18.03 rebuild would fix that, who knows. But I'm afraid that reinstall is inescapable. 

I've tried `nixos-rebuild` with `--repair` flag. It doesn't fix this issue, setting a warning:
```warning: the following units failed: vboxnet0.service

● vboxnet0.service - VirtualBox vboxnet0 Interface
   Loaded: loaded (/nix/store/1z3mi0m860bghxs8axz9pw6if2n8ss7a-unit-vboxnet0.service/vboxnet0.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Mon 2018-04-30 13:03:04 +08; 1min 30s ago
  Process: 28871 ExecStopPost=/nix/store/69sdla5sqzhc0p05pq661zdsmmzllxcq-unit-script/bin/vboxnet0-post-stop (code=exited, status=1/FAILURE)
  Process: 28840 ExecStart=/nix/store/y5ip6qrc0jm1a7n4wi1dnn019i0sx8av-unit-script/bin/vboxnet0-start (code=exited, status=1/FAILURE)
 Main PID: 28840 (code=exited, status=1/FAILURE)

апр 30 13:03:04 ckopo-nix vboxnet0-start[28840]: VBoxManage: error: Code NS_ERROR_SOCKET_FAIL (0xC1F30200) - IPC daemon socket error (extended info not available)
апр 30 13:03:04 ckopo-nix vboxnet0-start[28840]: VBoxManage: error: Most likely, the VirtualBox COM server is not running or failed to start.
апр 30 13:03:04 ckopo-nix systemd[1]: vboxnet0.service: Main process exited, code=exited, status=1/FAILURE
апр 30 13:03:04 ckopo-nix vboxnet0-post-stop[28871]: VBoxManage: error: Failed to create the VirtualBox object!
апр 30 13:03:04 ckopo-nix vboxnet0-post-stop[28871]: VBoxManage: error: Code NS_ERROR_SOCKET_FAIL (0xC1F30200) - IPC daemon socket error (extended info not available)
апр 30 13:03:04 ckopo-nix vboxnet0-post-stop[28871]: VBoxManage: error: Most likely, the VirtualBox COM server is not running or failed to start.
апр 30 13:03:04 ckopo-nix systemd[1]: vboxnet0.service: Control process exited, code=exited status=1
апр 30 13:03:04 ckopo-nix systemd[1]: Failed to start VirtualBox vboxnet0 Interface.
апр 30 13:03:04 ckopo-nix systemd[1]: vboxnet0.service: Unit entered failed state.
апр 30 13:03:04 ckopo-nix systemd[1]: vboxnet0.service: Failed with result 'exit-code'.
warning: error(s) occurred while switching to the new configuration
```
