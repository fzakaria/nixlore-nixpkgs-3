From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] gcc: put target-specific libs in lib output
Date: Fri, 19 Apr 2019 16:00:47 +0000
Message-ID: <58606.c484941595@nixpkgs.nixlore.dev>
In-Reply-To: <58606@nixpkgs.nixlore.dev>
References: <58606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58606#issuecomment-484941595
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I change it so that `stripped` is `true`, regardless of whether it's a cross build, the situation improves:
```
% nix-store -q --tree $(nix eval nixpkgs.pkgsCross.armv7l-hf-multiplatform.hello-cpp.outPath | tr -d '"')
/nix/store/2mppyy5zjy5pif3l8sdq1wgy1p90p8cm-hello-cpp-2-armv7l-unknown-linux-gnueabihf
+---/nix/store/xz327z2wxlyadpgzjc35wxii8y4lalv5-glibc-2.27-armv7l-unknown-linux-gnueabihf
|   +---/nix/store/xz327z2wxlyadpgzjc35wxii8y4lalv5-glibc-2.27-armv7l-unknown-linux-gnueabihf [...]
+---/nix/store/5gbajh72z5srgfl9nlql02swv0lq65kl-armv7l-unknown-linux-gnueabihf-stage-final-gcc-7.4.0-lib
    +---/nix/store/xz327z2wxlyadpgzjc35wxii8y4lalv5-glibc-2.27-armv7l-unknown-linux-gnueabihf [...]
    +---/nix/store/mp3wggh2bbi024dxgvmpaciw151z7gb0-glibc-2.27-armv7l-unknown-linux-gnueabihf-dev
    |   +---/nix/store/4hdk8s79nk2q6wiydf3ir4gcm6a4wy3b-linux-headers-4.19.16
    |   +---/nix/store/xz327z2wxlyadpgzjc35wxii8y4lalv5-glibc-2.27-armv7l-unknown-linux-gnueabihf [...]
    |   +---/nix/store/kci03hbarl3i9ik212pwcb7bkacab7pp-glibc-2.27-armv7l-unknown-linux-gnueabihf-bin
    |       +---/nix/store/xz327z2wxlyadpgzjc35wxii8y4lalv5-glibc-2.27-armv7l-unknown-linux-gnueabihf [...]
    +---/nix/store/5gbajh72z5srgfl9nlql02swv0lq65kl-armv7l-unknown-linux-gnueabihf-stage-final-gcc-7.4.0-lib [...]
```
```
% nix why-depends --all /nix/store/5gbajh72z5srgfl9nlql02swv0lq65kl-armv7l-unknown-linux-gnueabihf-stage-final-gcc-7.4.0-lib /nix/store/mp3wggh2bbi024dxgvmpaciw151z7gb0-glibc-2.27-armv7l-unknown-linux-gnueabihf-dev 
/nix/store/5gbajh72z5srgfl9nlql02swv0lq65kl-armv7l-unknown-linux-gnueabihf-stage-final-gcc-7.4.0-lib
╚═══lib/libgcc_s.so.1: …ld/build/gcc/include./nix/store/mp3wggh2bbi024dxgvmpaciw151z7gb0-glibc-2.27-armv7l-unknown-linux…
    => /nix/store/mp3wggh2bbi024dxgvmpaciw151z7gb0-glibc-2.27-armv7l-unknown-linux-gnueabihf-dev
```
However, we do still have a reference to `glibc-2.27-armv7l-unknown-linux-gnueabihf-dev` in there.
