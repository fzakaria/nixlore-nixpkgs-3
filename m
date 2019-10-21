From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Mon, 21 Oct 2019 08:38:33 +0000
Message-ID: <70352.c544411032@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-544411032
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't have network access in the container, so just running above script during the test won't work.

We could use `fetchurl` and a known-hash to fetch images upfront, but it doesn't look like the image on that path is stable, but regularily updated, right?
Using `mkosi` would also be hard - because the bootstrapping tools it calls need network access. I guess we should just fill a bunch of random numbers like the systemd testsuite does, and sign it with a dummy key which we also configure put at systemd's `import-pubring.gpg.` We can't start this bunch of random numbers, but we can at least check the import and verification phase worked. 

In addition to the `image.tar.xz`, nspawn downloads `SHA256SUMS` and `SHA256SUMS.gpg`. I'm not sure if that's also the case if we import locally.
If it isn't, we could still cheat by enabling an nginx, creating the "image" there, and point `machinectl pull-tar` to localhost.

It might be a good idea to put these tests in a new `nixos/tests/systemd-nspawn.nix` - I think @arianvp also also has some nspawn-specific tests in the pipeline too.
