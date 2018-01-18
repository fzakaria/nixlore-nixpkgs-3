From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Avoid kernel sources reference in a kernel module closure
Date: Thu, 18 Jan 2018 12:12:28 +0000
Message-ID: <34006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34006
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I build a kernel module by using `pkgs.linuxPackages.kernel.dev` to provide kernel sources. The output path of the built module have a reference to the output path of `pkgs.linuxPackages.kernel.dev` because there is occurrences of the `pkgs.linuxPackages.kernel.dev` hash in the module binary.

This is because the build Makefile in the kernel source (`/nix/store/8isavlq67qrhd9xqb672h4p4waymyj24-linux-4.9.49-dev/lib/modules/4.9.49/build/Makefile`) contains an occurence to the hash:
```
MAKEARGS := -C /nix/store/8isavlq67qrhd9xqb672h4p4waymyj24-linux-4.9.49-dev/lib/modules/4.9.49/source
```

As a workaround, I'm copying kernel sources and patching this Makefile to change this path before building the module. The module works well and there is no more dependencies.

I don't know what is the good way to avoid this useless dependencies.
Is it possible to explicitly remove references of a derivation?
Or is there a parameter at module build time to avoid this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34006
