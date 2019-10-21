From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Mon, 21 Oct 2019 00:30:49 +0000
Message-ID: <70352.r304290646@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#pullrequestreview-304290646
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Cool, gnupg now is only 1.1MiB!

Can we add some basic test of this feature into `nixos/tests/systemd.nix`?

Probably something like in upstream's test suite: `test/TEST-25-IMPORT/testsuite.sh`:
```
dd if=/dev/urandom of=/var/tmp/testimage.raw bs=$((1024*1024+7)) count=5

# Test import
machinectl import-raw /var/tmp/testimage.raw
machinectl image-status testimage
test -f /var/lib/machines/testimage.raw
cmp /var/tmp/testimage.raw /var/lib/machines/testimage.raw
```

… but with verifying a signature too.
