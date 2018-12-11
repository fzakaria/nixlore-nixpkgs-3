From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ikos: init at 2.1
Date: Tue, 11 Dec 2018 23:46:57 +0000
Message-ID: <51887.rc240835384@nixpkgs.nixlore.dev>
In-Reply-To: <51887.patch.328fbcff60e9@nixpkgs.nixlore.dev>
References: <51887@nixpkgs.nixlore.dev> <51887.patch.328fbcff60e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51887#discussion_r240835384
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/ikos/default.nix b/pkgs/development/tools/analysis/ikos/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, boost
> +, gmp, llvmPackages_7, sqlite, python3

You should just take an `llvmPackages` argument here, and then set that to `llvmPackages_7` in all-packages.nix, like [this](https://github.com/NixOS/nixpkgs/blob/ad3e9191d16722ea3eec32f4cd689eea730f39f6/pkgs/top-level/all-packages.nix#L8466-L8468).

Additionally, you're currently referencing two different `stdenv`s – the normal one, and `llvmPackages_7.stdenv`. You could consider passing the LLVM packages in as an override from all-packages.nix to make this a little less confusing.

All together, it'd look something like this:

```nix
callPackage ../development/tools/analysis/ikos {
  inherit (llvmPackages_7) stdenv clang llvm;
}
```

That way, your package definition isn't referencing a specific version of LLVM. We generally try to avoid that.
