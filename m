From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] virtualbox: 5.0.26 -> 5.1.6
Date: Tue, 13 Sep 2016 06:30:24 +0000
Message-ID: <18540.c246587763@nixpkgs.nixlore.dev>
In-Reply-To: <18540@nixpkgs.nixlore.dev>
References: <18540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18540#issuecomment-246587763
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, `net-hostonlyif` fails as well with the same issue, here is the build log:

https://headcounter.org/hydra/log/8qqzihwzig8rq2vj32w8hd457zpdp352-vm-test-run-virtualbox-net-hostonlyif.drv

And the build log from `systemd-detect-virt`:

https://headcounter.org/hydra/log/kqm2q44mp3za2j55ylrbbwhbibxma2g6-vm-test-run-virtualbox-systemd-detect-virt.drv

So the machine state is `PoweredOff` but the `VirtualBox --startvm` process is still running, so killing the process before the `unregistervm` let's the tests pass.

If you can reproduce this issue on a real machine, that would be quite helpful, possibly by running the VM debugger (`VirtualBox --startvm $name --debug`). Interestingly when running the tests with a debug build the issue doesn't happen and the tests run well :unamused:

Okay, but now :zzz:, c'ya later.
