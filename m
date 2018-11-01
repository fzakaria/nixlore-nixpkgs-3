From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium build cycling on Hydra
Date: Thu, 01 Nov 2018 16:19:25 +0000
Message-ID: <49442.c435095942@nixpkgs.nixlore.dev>
In-Reply-To: <49442@nixpkgs.nixlore.dev>
References: <49442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49442#issuecomment-435095942
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build succeeded but the tests are now failing due to changes in the sandbox outputs.

@bendlas Could you have a look at them?

Here is a screenshot of the VM test that fails:

![2018-11-01-132444_1452x695_scrot](https://user-images.githubusercontent.com/638836/47864217-5bb53e80-ddf9-11e8-85f0-fcd414253913.png)

The logs from 18.09 before the recent systemd bump: https://gist.github.com/andir/2b64a68bb0bf953ebe02102aca358b44 & hydra log for comparison https://nix-cache.s3.amazonaws.com/log/adaq71i6yc400pm392d4hc04xwl9ick1-vm-test-run-chromium-stable.drv

hydra build: https://hydra.nixos.org/build/83250711
