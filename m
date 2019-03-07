From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.16.0 -> 1.17.0
Date: Thu, 07 Mar 2019 13:53:47 +0000
Message-ID: <57019.rc263390848@nixpkgs.nixlore.dev>
In-Reply-To: <57019.patch.2a4a90f7402a@nixpkgs.nixlore.dev>
References: <57019@nixpkgs.nixlore.dev> <57019.patch.2a4a90f7402a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57019#discussion_r263390848
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
> @@ -37,7 +37,11 @@ rustPlatform.buildRustPackage rec {
>    postInstall = ''
>      pushd $out/bin
>      mv rustup-init rustup
> -    for link in cargo rustc rustdoc rust-gdb rust-lldb rls rustfmt cargo-fmt cargo-clippy; do
> +    binlinks=(
> +      cargo rustc rustdoc rust-gdb rust-lldb rls rustfmt cargo-fmt

Is there a nice way to check if we are missing a (new) link? I guess we might run into issues with future updates where new commands are being introduced that we didn't catch.
