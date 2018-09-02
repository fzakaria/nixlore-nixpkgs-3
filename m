From: "luigy" <luigy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: Get rid off `crossAttrs`, and `makeStdenvCross`
Date: Sun, 02 Sep 2018 15:42:37 +0000
Message-ID: <44068.c417939577@nixpkgs.nixlore.dev>
In-Reply-To: <44068@nixpkgs.nixlore.dev>
References: <44068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44068#issuecomment-417939577
X-GitHub-Login: luigy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

edit: This is being tracked on https://github.com/NixOS/nixpkgs/issues/45993

@Ericson2314 still getting other errors for `aarch64-{android-prebuilt,multiplatform}'` that I suspect are related to this?

```
> nix-build -A hello --arg crossSystem '(import ./. {}).lib.systems.examples.aarch64-android-prebuilt'

these derivations will be built:
  /nix/store/3lhbi028d2ad4i9vddrn7xh4kasx2j7x-bionic-prebuilt-aarch64-unknown-linux-android.drv
  /nix/store/w4nnfxjd7scfb4ri8djhhij8y2f7zzx3-aarch64-unknown-linux-android-ndk-gcc-binutils-wrapper.drv
  /nix/store/871ky1r0n0qsfsxgd6gq3yi4fafzh3jx-aarch64-unknown-linux-android-ndk-gcc-binutils-wrapper.drv
  /nix/store/ffhgm7mh8zh7rr745mzhrd20808b7i9k-stdenv-linux.drv
  /nix/store/if4794r90qv69cs4z262xpq0nh72nw0b-hello-2.10-aarch64-unknown-linux-android.drv
error: a 'aarch64-linux' is required to build '/nix/store/3lhbi028d2ad4i9vddrn7xh4kasx2j7x-bionic-prebuilt-aarch64-unknown-linux-android.drv', but I am a 'x86_64-linux'
```
