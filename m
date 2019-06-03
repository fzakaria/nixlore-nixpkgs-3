From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Feature/qt clang integration
Date: Mon, 03 Jun 2019 14:52:53 +0000
Message-ID: <61348.rc289885521@nixpkgs.nixlore.dev>
In-Reply-To: <61348.rc289809632@nixpkgs.nixlore.dev>
References: <61348@nixpkgs.nixlore.dev> <61348.rc289809632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61348#discussion_r289885521
X-GitHub-Login: abbradar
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

Okay, but where does the modified file come from? Qt Creator's fork? It might be a good idea to explain it as a comment in expression along with a link to the original patch (which doesn't change this `CMakeLists.txt`).
