From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: build with system llvm and jemalloc
Date: Thu, 01 Nov 2018 08:29:11 +0000
Message-ID: <49557.rc229969411@nixpkgs.nixlore.dev>
In-Reply-To: <49557.rc229913577@nixpkgs.nixlore.dev>
References: <49557@nixpkgs.nixlore.dev> <49557.rc229913577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49557#discussion_r229969411
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -29,7 +29,7 @@ in rec {
>        ./patches/disable-test-inherit-env.patch
>      ];
>  
> -    forceBundledLLVM = true;
> +    withBundledLLVM = false;

It broke the tests back then https://github.com/NixOS/nixpkgs/commit/7bd191df6a861e02d5bf2b36a03f6dc70e3e6bfd
It could be still ok though:

- Archlinux does this as well: https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/rust 
- Ubuntu uses the bundled one: https://git.launchpad.net/ubuntu/+source/rustc/tree/debian/control?h=ubuntu/cosmic
- Opensuse uses the system one: https://build.opensuse.org/package/view_file/devel:languages:rust/rust/rust.spec?expand=1

Since you deal with rust backports sometimes for firefox what would you prefer @andir ?
I guess in the worst case it should be still possible to just re-enable the bundled version in backported version.
