From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.24 build failure: /bin/sh: bad interpreter: No such file or directory -- missing build-sandbox-paths glibc in the build chroot
Date: Sun, 28 Aug 2016 15:49:36 +0000
Message-ID: <18015.c242981888@nixpkgs.nixlore.dev>
In-Reply-To: <18015@nixpkgs.nixlore.dev>
References: <18015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18015#issuecomment-242981888
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i believe i have located the problem

the $out $dev and $bin outputs of glibc where present in /nix/store, and in-use by the /bin/sh reference in nix.conf for chroots

but $static and $debug where missing, and without a binary cache, it had to re-compile all 5 outputs

and $out cant be present in the chroot while being built, so that bind-mount gets skipped, and now /bin/sh is broken
