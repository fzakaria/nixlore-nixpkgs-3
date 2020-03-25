From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add option to enable ozone (for Wayland)
Date: Wed, 25 Mar 2020 19:07:02 +0000
Message-ID: <82919.rc398102197@nixpkgs.nixlore.dev>
In-Reply-To: <82919.patch.b3e1a1bbbb5b@nixpkgs.nixlore.dev>
References: <82919@nixpkgs.nixlore.dev> <82919.patch.b3e1a1bbbb5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82919#discussion_r398102197
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -216,6 +219,10 @@ let
>        ln -s ${stdenv.cc}/bin/clang              third_party/llvm-build/Release+Asserts/bin/clang
>        ln -s ${stdenv.cc}/bin/clang++            third_party/llvm-build/Release+Asserts/bin/clang++
>        ln -s ${llvmPackages.llvm}/bin/llvm-ar    third_party/llvm-build/Release+Asserts/bin/llvm-ar
> +    '' + optionalString useOzone ''
> +       #substituteInPlace third_party/wayland/features.gni \
> +       # --replace 'system_wayland_scanner_path = "/usr/bin/wayland-scanner"' \
> +       # 'system_wayland_scanner_path = "${wayland}/bin/wayland-scanner"'

And please don't forget to remove this, if `system_wayland_scanner_path = "${wayland}/bin/wayland-scanner";` works as expected - thanks :)
