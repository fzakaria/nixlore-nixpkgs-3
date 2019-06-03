From: "deadloko" <deadloko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Feature/qt clang integration
Date: Mon, 03 Jun 2019 13:48:55 +0000
Message-ID: <61348.rc289853605@nixpkgs.nixlore.dev>
In-Reply-To: <61348.rc289809632@nixpkgs.nixlore.dev>
References: <61348@nixpkgs.nixlore.dev> <61348.rc289809632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61348#discussion_r289853605
X-GitHub-Login: deadloko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/8/clang/clang_qtcreator_support.patch b/pkgs/development/compilers/llvm/8/clang/clang_qtcreator_support.patch
> @@ -0,0 +1,334 @@
> [...]
> ++add_subdirectory(clazy)
> + add_subdirectory(clang-tidy)
> + add_subdirectory(clang-tidy-vs)
> + 
> +diff --git a/tools/extra/clazy/CMakeLists.txt b/tools/extra/clazy/CMakeLists.txt
> +index d61714d0..f563976f 100644
> +--- a/tools/extra/clazy/CMakeLists.txt
> ++++ b/tools/extra/clazy/CMakeLists.txt

We need to build clazy as clang plugin, not stand alone version, to be later invoked from clang executable.
