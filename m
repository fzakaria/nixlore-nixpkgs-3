From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Sat, 21 Jul 2018 20:51:47 +0000
Message-ID: <43833.c406822849@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#issuecomment-406822849
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would really like to see tests for essential utilities like these, especially with all the ongoing changes such as cross-compilation and, though irrelevant here, musl.

I guess my opinion would be that the best way to test this stuff is to build more stuff that depends on it. Right now for cross we do have some cross jobs (https://hydra.nixos.org/jobset/nixpkgs/cross-trunk#tabs-jobs) but they are not blocking right now. To test patchShebangs we would need some runtime tests. NixOS has a lot of good ones for that. Maybe we can cross compile a vm image then run them on QEMU?
