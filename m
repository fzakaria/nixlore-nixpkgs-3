From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.24 build failure: /bin/sh: bad interpreter: No such file or directory -- missing build-sandbox-paths glibc in the build chroot
Date: Fri, 26 Aug 2016 22:47:31 +0000
Message-ID: <18015.c242869981@nixpkgs.nixlore.dev>
In-Reply-To: <18015@nixpkgs.nixlore.dev>
References: <18015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18015#issuecomment-242869981
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra, no!  I have completely misinterpreted things!

The failure happens because `build-sandbox-paths` isn't honored -- instead of the glibc bash is linked against (`/nix/store/i0jphfihyndhv9lh1bgi1vlzygc1w8n1-glibc-2.24`), the bootstrap one is mounted -- `/nix/store/wl89vbkp25zp9xq1pgnvxlbm1cgqyb0q-bootstrap-glibc`.

Now the question is why `bootstrap-glibc` is bind-mounted instead of whatever `glibc` dictated by the `bash`/`glibc` pair in `nix.conf://build-sandbox-path`..
