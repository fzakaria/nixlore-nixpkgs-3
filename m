From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang++ works in nix-shell, but doesn't when installed into the user profile
Date: Sat, 11 Aug 2018 00:55:53 +0000
Message-ID: <44860.c412239472@nixpkgs.nixlore.dev>
In-Reply-To: <44860@nixpkgs.nixlore.dev>
References: <44860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44860#issuecomment-412239472
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, while I agree with the general idea of https://nixos.wiki/wiki/FAQ/I_installed_a_library_but_my_compiler_is_not_finding_it._Why%3F, a small number of packages need to use the compiler at runtime (for instance https://cffi.readthedocs.io/en/latest/cdef.html#letting-the-c-compiler-fill-the-gaps). Which means the compiler should work outside a nix-shell even if it doesn't (and shouldn't!) search `~/.nix-profile/include` or `~/.nix-profile/lib` for headers and libraries.
