From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: init at 3.1
Date: Sun, 05 Feb 2017 14:57:56 +0000
Message-ID: <22098.rc99490946@nixpkgs.nixlore.dev>
In-Reply-To: <22098.rc99457867@nixpkgs.nixlore.dev>
References: <22098@nixpkgs.nixlore.dev> <22098.rc99457867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22098#discussion_r99490946
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -0,0 +1,251 @@
> [...]
> +    cp -r ${sources.llvm} llvm
> +    cp -r ${sources.compilerrt} compiler-rt
> +    cp -r ${sources.cmark} cmark
> +    cp -r ${sources.lldb} lldb
> +    cp -r ${sources.llbuild} llbuild
> +    cp -r ${sources.pm} swiftpm
> +    cp -r ${sources.xctest} swift-corelibs-xctest
> +    cp -r ${sources.foundation} swift-corelibs-foundation

Yep! What's built is described by the preset we're using, which is a modified version of what they use on the linux buildbots:
https://github.com/NixOS/nixpkgs/pull/22098/files#diff-207758b47bdae6fde307317858e26f47R715
(which references the `mixin_linux_installation` preset: https://github.com/NixOS/nixpkgs/pull/22098/files#diff-207758b47bdae6fde307317858e26f47R681).

It's possible we can break these apart eventually but I don't think it would be easy or even worth it--AFAICT the components are all very much meant to be built/tested together.

Also this does take a while to build... :).
