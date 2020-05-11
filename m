From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Specify /bin/sh shell when running a bourne shell script as the user
Date: Mon, 11 May 2020 10:51:53 +0000
Message-ID: <87414.c626628869@nixpkgs.nixlore.dev>
In-Reply-To: <87414@nixpkgs.nixlore.dev>
References: <87414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87414#issuecomment-626628869
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>So far, the `Machine.execute` method (which is used under the hood) isn't able to be used interactively, also when using the interactive ptpython REPL.

Oh, my fault, `/bin/sh` is inside the VM, not outside. Right, then `/bin/sh` and the `Machine.execute` environment have to be in sync inside VM, even if a switch is being tested.
