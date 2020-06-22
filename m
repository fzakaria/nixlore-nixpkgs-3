From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] C++ compilers: Be sane with standard libraries
Date: Mon, 22 Jun 2020 06:59:58 +0000
Message-ID: <85189.c647326628@nixpkgs.nixlore.dev>
In-Reply-To: <85189@nixpkgs.nixlore.dev>
References: <85189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85189#issuecomment-647326628
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We also have some tools that consume the c/c++ standard includes: cquery, clang-tools and ccls

As it turns out those are not affected by this change. I removed cquery last week. Clangd and CCLS only take the libcxx include path as input. I remember to use `default_cxx_stdlib_compile` for youcompletme at some point, but this was more of a hack and using something like `${llvmPackages.libcxx}/include/c++/v1` would be cleaner.
