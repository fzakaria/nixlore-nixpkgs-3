From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build package with dependency, which is not in nixpkgs.
Date: Sat, 11 Nov 2017 23:50:20 +0000
Message-ID: <31456.c343702824@nixpkgs.nixlore.dev>
In-Reply-To: <31456@nixpkgs.nixlore.dev>
References: <31456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31456#issuecomment-343702824
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here you are, it works now: [mrsorcus.tar.gz](https://github.com/NixOS/nixpkgs/files/1464238/mrsorcus.tar.gz)

Problems that I've noticed in your code:

1. `binding.cr`, first line: should be without `lib` prefix, i.e. `@[Link("libbinn")]` -> `@[Link("binn")]`, this goes straight into the linker as `-lbinn`.
2. `binn.nix`, `src`: better to use `fetchFromGitHub` when you fetch from GitHub. It's both faster and more neat. Also, you don't have a hash (`sha256`) or revision (`rev`) in `src`: both should be present in order for fetcher to work.
3. `binn.nix`, `buildInputs`: binn actually uses GCC even if Clang is installed, see their Makefile.
4. `binn.nix`, `preBuild`: it's cleaner to just substitute `/usr` to `$out`, see: https://nixos.org/nixpkgs/manual/#fun-substituteInPlace

Besides that, I've cleaned up `default.nix` and removed unused stuff to make it more straightforward. Both `nix-shell` and `nix-build` work:

```
[chronos@yegatool:~/Desktop/mrsorcus]$ nix-build
/nix/store/5vr6d9hbm03x167rjwl721d55hwhha33-binn-crystal-binding

[chronos@yegatool:~/Desktop/mrsorcus]$ ./result
Pointer(Binn::Binn)@0x18c62d0

[chronos@yegatool:~/Desktop/mrsorcus]$ nix-shell

[nix-shell:~/Desktop/mrsorcus]$ crystal build binding.cr

[nix-shell:~/Desktop/mrsorcus]$ ./binding 
Pointer(Binn::Binn)@0xedc2d0
```
