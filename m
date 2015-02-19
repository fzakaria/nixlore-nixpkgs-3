From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vboxnet0.service failed
Date: Thu, 19 Feb 2015 05:04:54 +0000
Message-ID: <6037.c74999807@nixpkgs.nixlore.dev>
In-Reply-To: <6037@nixpkgs.nixlore.dev>
References: <6037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6037#issuecomment-74999807
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmunz: Thanks a lot, the connection isn't much faster but at least it's stable now :-)

Okay, I have been able to reproduce it via:
``` shell
nix-build -E 'import <nixpkgs/nixos/tests/make-test.nix> {
  machine.boot.cleanTmpDir = true;
  machine.services.virtualboxHost.enable = true;
  testScript = "$machine->waitForUnit(\"vboxnet0.service\");";
}'
```
So the `vboxnet0.service` is running `VBoxManage hostonlyif create` within a private `/tmp` namespace. Unfortunately, the tmpfiles reaper causes a race condition during that command, because it is accessing the `/tmp` directory via `VBOX_USER_HOME` and the reaper cannot properly map the VBoxManager pid (or really: pid**S**) to those files.

In order to fix this I'd ensure that the outer shell process (`script` within the service) is holding `$(mktemp -d)`, which in turn is passed to `VBOX_USER_HOME`.

@geerds: Can you please confirm that it is indeed the `boot.cleanTmpDir` option?
