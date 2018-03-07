From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: setuid-wrapper: simplify readlink logic
Date: Wed, 07 Mar 2018 21:03:51 +0000
Message-ID: <35893.c371283864@nixpkgs.nixlore.dev>
In-Reply-To: <35893@nixpkgs.nixlore.dev>
References: <35893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35893#issuecomment-371283864
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Receiving a failure in

`nix-build --no-out-link nixos/release.nix -A tests.jenkins.x86_64-linux --show-trace`

as of this patch. Error message is:

~~~
master: running command: sudo -u jenkins groups
master# sudo: /nix/store/542sjh7nc2vz3cz28ii864lif3k4h98z-wrapper.c:190: main: Assertion `selfPathSize < selfPathCap' failed.
master: exit status 134
master: must succeed: sudo -u jenkins groups | grep jenkins | grep users
master# sudo: /nix/store/542sjh7nc2vz3cz28ii864lif3k4h98z-wrapper.c:190: main: Assertion `selfPathSize < selfPathCap' failed.
master: exit status 1
master: output:
error: command `sudo -u jenkins groups | grep jenkins | grep users' did not succeed (exit code 1)
command `sudo -u jenkins groups | grep jenkins | grep users' did not succeed (exit code 1)

~~~

No further investigation has been done yet.
