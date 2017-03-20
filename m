From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build with clang 4.0?
Date: Mon, 20 Mar 2017 09:31:51 +0000
Message-ID: <24115.c287710684@nixpkgs.nixlore.dev>
In-Reply-To: <24115@nixpkgs.nixlore.dev>
References: <24115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24115#issuecomment-287710684
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `all-packages.nix`, `clangStdenv` is defined as:
````
clangStdenv = if stdenv.isDarwin then stdenv else lowPrio llvmPackages.stdenv;
````

So it sounds like you can replace your use of `clangStdenv` with `llvmPackages_4.stdenv`.
