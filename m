From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.matomo: port to python
Date: Mon, 02 Dec 2019 01:52:17 +0000
Message-ID: <74756.c560192951@nixpkgs.nixlore.dev>
In-Reply-To: <74756@nixpkgs.nixlore.dev>
References: <74756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74756#issuecomment-560192951
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the test file we have you can do
```
nix-build nixos/tests/matomo.nix -A matomo-beta.driver
./result/bin/nixos-run-vms
```
That will launch a VM with the environment the tests run (in this case the beta, but matomo.driver works as well). The VM is named `machine`.
```
ls /tmp/vm-state-machine/
machine.qcow2  monitor  shell  xchg
```
It's... a persistent state machine. :) If I test the installation process on the beta one and then do the same on the stable one it will anger matomo for trying to downgrade it. (I'm trying to add more tests than we have right now) It also means I can't test both at the same time, and have to take manual steps that I'll forget to do to make sure I'm doing everything I need to do for accurate test results.

With something like the one in my gist they don't share state
```
nix-build nixos/tests/test-matomo.nix -A matomo-beta.driver -A matomo-stable.driver
./result/bin/nixos-run-vms
./result-2/bin/nixos-run-vms

ls /tmp/vm-state-matomo_*
/tmp/vm-state-matomo_beta:
matomo_beta.qcow2  monitor  shell  xchg

/tmp/vm-state-matomo_stable:
matomo_stable.qcow2  monitor  shell  xchg
```

[like so :smiley:](https://myfriendshate.me/files/2019-12-02-014719_2880x1800_scrot.png)
