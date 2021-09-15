From: "mzabani" <mzabani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does runInLinuxVM really need "kvm" in systemFeatures?
Date: Wed, 15 Sep 2021 20:46:52 +0000
Message-ID: <67079.c920364273@nixpkgs.nixlore.dev>
In-Reply-To: <67079@nixpkgs.nixlore.dev>
References: <67079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67079#issuecomment-920364273
X-GitHub-Login: mzabani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone bumps into this trying to build docker images without support for kvm, I just created an overlay that implements @christian-marie 's suggestion at https://github.com/mzabani/codd/blob/7b6502b7b8e6d4a9c238f9c235cc105eca5ab5e4/nix/docker/no-kvm-overlay.nix

It's hacky, as the comments in the file say.
Also, I tested both with and without kvm enabled and verified that md5 sums of the results differ (at least for my project), so apparently it would really have to be an explicit flag.
