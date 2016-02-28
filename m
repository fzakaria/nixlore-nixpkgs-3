From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NIX_ENFORCE_PURITY breaks `ekam` in hard to diagnose ways
Date: Sun, 28 Feb 2016 04:26:41 +0000
Message-ID: <13532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13532
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Kernel: `Linux meep 4.3.5-300.fc23.x86_64 #1 SMP Mon Feb 1 03:18:41 UTC 2016 x86_64 x86_64 x86_64 GNU/Linux`
- System: Fedora release 23
- Nix version: nix-env (Nix) 1.10
- Nixpkgs version: 16.03pre76763.be0abb3

I had a lot of trouble trying to build [ekam](https://github.com/sandstorm-io/ekam) in a nix expression recently. In a `nix-build` it would fail, but everything I did to reproduce that outside of a `nix-build` worked:
- copy the `src` directory from the store and build with my system compiler
- copy the `src` directory from the store and compile inside `nix-shell --pure`

The `nix-shell` step was the best I could do to reproduce the nix build environment, but I was _still_ unable to reproduce the failure.

I suspected the problem boiled down to include paths being missing, because ekam is rather novel in its use of virtual paths like `/ekam-provider/c++header/capnp/generated-header-support.h` (which is resolved to a real path by ekam's injected LD_PRELOAD library)

So on a hunch I dug into the `g++` wrapper script. The NIX_ENFORCE_PURITY logic jumped out as something that could be skipping non-nix paths. So I tried adding `NIX_ENFORCE_PURITY = "0";
` to my derivation. This still didn't work. I had to grep nixpkgs to see how to turn this off, and it's apparently done with `preHook = "unset NIX_ENFORCE_PURITY";`.

So to summarize:
- `nix-shell --pure` didn't set NIX_ENFORCE_PURITY, which seems like a bug to me. This would have made debugging much easier.
- setting `NIX_ENFORCE_PURITY="0"` in my derivation did nothing, I had to override the `preHook`. This doesn't seem like it needs to be special (but maybe there's a good reason for it?)
- I didn't get any indication that my include paths were being skipped. This would have been printed if I'd enabled `$NIX_DEBUG` but I didn't know about that flag. I'm not sure what could be improved here, since presumably this causes a _lot_ of noise given how often the compiler is invoked.
- Would it be OK to allow include paths outside the nix store, _as long as they don't exist_ at build time? This is admittedly a pretty weird thing to do on ekim's part, but I don't think it would lead to impurity.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13532
