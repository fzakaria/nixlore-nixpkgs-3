From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable initrd modules required by cryptsetup --kernel-crypto
Date: Sun, 02 Jun 2019 18:59:23 +0000
Message-ID: <42163.c498056555@nixpkgs.nixlore.dev>
In-Reply-To: <42163@nixpkgs.nixlore.dev>
References: <42163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42163#issuecomment-498056555
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `installer.luksroot` NixOS test works with and the kernel userapace crypto API enabled in `cryptsetup` on at least 19.03. `cryptsetup` was updated to 2.0.6 in the meantime, maybe the bug was fixed? Haven't noticed anything in `cryptsetup` release notes. This API shouldn't in fact be need for LUKS, only for tcrypt and the benchmark.

@cript0nauta Did you also run the test or did you just notice that on your local machine? Do you have any non-standard config concerning the initrd?
