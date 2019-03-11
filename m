From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bcc: fix build
Date: Mon, 11 Mar 2019 18:15:52 +0000
Message-ID: <56833.rc264364883@nixpkgs.nixlore.dev>
In-Reply-To: <56833.rc264352485@nixpkgs.nixlore.dev>
References: <56833@nixpkgs.nixlore.dev> <56833.rc264352485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56833#discussion_r264364883
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bcc/default.nix b/pkgs/os-specific/linux/bcc/default.nix
> @@ -19,7 +19,7 @@ python.pkgs.buildPythonApplication rec {
>    buildInputs = [
>      llvmPackages.llvm llvmPackages.clang-unwrapped kernel
>      elfutils luajit netperf iperf
> -    systemtap.stapBuild
> +    systemtap.stapBuild flex

May also need `libfl.so`, FWIW, I don't remember the details for it but sometimes that's needed (or `libfl.a` or whatever).
