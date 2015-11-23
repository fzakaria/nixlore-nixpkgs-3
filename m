From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm: 0.12 -> 0.13 update broken
Date: Mon, 23 Nov 2015 14:50:26 +0000
Message-ID: <11224.c158958199@nixpkgs.nixlore.dev>
In-Reply-To: <11224@nixpkgs.nixlore.dev>
References: <11224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11224#issuecomment-158958199
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To recap, sddm will start now in a VM, but it won't start on my physical machine. Moreover, the physical machine hangs, i.e. it becomes unresponsive to keyboard input. The log shows this:

```
Nov 23 08:24:38 mugen systemd[1]: Starting X11 Server...
Nov 23 08:24:38 mugen systemd[1]: Started X11 Server.
Nov 23 08:24:38 mugen display-manager-start[1211]: /nix/store/nhsqqwjyljfbfsqkl4wx34h00ajcdkch-xauth-1.0.9/bin/xauth: (stdin):1:  bad "remove" command line
Nov 23 08:24:38 mugen display-manager-start[1211]: /nix/store/nhsqqwjyljfbfsqkl4wx34h00ajcdkch-xauth-1.0.9/bin/xauth: (stdin):2:  bad "add" command line
Nov 23 08:24:38 mugen sddm-helper[1214]: pam_systemd(sddm-greeter:session): Failed to create session: Resource deadlock avoided
Nov 23 08:24:38 mugen display-manager-start[1211]: /nix/store/nhsqqwjyljfbfsqkl4wx34h00ajcdkch-xauth-1.0.9/bin/xauth: (stdin):1:  bad "remove" command line
Nov 23 08:24:38 mugen display-manager-start[1211]: /nix/store/nhsqqwjyljfbfsqkl4wx34h00ajcdkch-xauth-1.0.9/bin/xauth: (stdin):2:  bad "add" command line
Nov 23 08:24:38 mugen sddm[1211]: QProcess: Destroyed while process ("/nix/store/lf95ixzf9pqrk8jx06mnz5j715j6234h-sddm-0.13.0/libexec/sddm-helper") is still running.
Nov 23 08:24:38 mugen display-manager-start[1211]: /nix/store/nhsqqwjyljfbfsqkl4wx34h00ajcdkch-xauth-1.0.9/bin/xauth: (stdin):1:  bad "remove" command line
Nov 23 08:24:38 mugen display-manager-start[1211]: /nix/store/nhsqqwjyljfbfsqkl4wx34h00ajcdkch-xauth-1.0.9/bin/xauth: (stdin):2:  bad "add" command line
Nov 23 08:24:38 mugen sddm[1211]: QProcess: Destroyed while process ("/nix/store/lf95ixzf9pqrk8jx06mnz5j715j6234h-sddm-0.13.0/libexec/sddm-helper") is still running.
Nov 23 08:24:39 mugen display-manager-start[1211]: /nix/store/nhsqqwjyljfbfsqkl4wx34h00ajcdkch-xauth-1.0.9/bin/xauth: (stdin):1:  bad "remove" command line
Nov 23 08:24:39 mugen display-manager-start[1211]: /nix/store/nhsqqwjyljfbfsqkl4wx34h00ajcdkch-xauth-1.0.9/bin/xauth: (stdin):2:  bad "add" command line
Nov 23 08:24:39 mugen sddm[1211]: QProcess: Destroyed while process ("/nix/store/lf95ixzf9pqrk8jx06mnz5j715j6234h-sddm-0.13.0/libexec/sddm-helper") is still running.
Nov 23 08:24:39 mugen sddm-helper[1243]: Received a wrong opcode instead of AUTHENTICATED: 0
Nov 23 08:24:39 mugen systemd[1]: display-manager.service: Main process exited, code=killed, status=11/SEGV
Nov 23 08:24:39 mugen systemd[1]: display-manager.service: Unit entered failed state.
Nov 23 08:24:39 mugen systemd[1]: display-manager.service: Failed with result 'signal'.
Nov 23 08:24:39 mugen systemd[1]: display-manager.service: Service hold-off time over, scheduling restart.
Nov 23 08:24:39 mugen systemd[1]: Stopped X11 Server.
Nov 23 08:24:39 mugen systemd[1]: display-manager.service: Start request repeated too quickly.
Nov 23 08:24:39 mugen systemd[1]: Failed to start X11 Server.
Nov 23 08:24:39 mugen systemd[1]: display-manager.service: Unit entered failed state.
Nov 23 08:24:39 mugen systemd[1]: display-manager.service: Failed with result 'start-limit'.
```
