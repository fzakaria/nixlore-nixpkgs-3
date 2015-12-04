From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: some drivers have problems with llvm-3.7
Date: Fri, 04 Dec 2015 17:58:58 +0000
Message-ID: <11467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11467
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At eeb2935 on a virtualbox:

```
Dec 04 17:40:13 nixos gdm-Xorg-:0[544]: LLVM ERROR: inconsistency in registered CommandLine options
Dec 04 17:40:13 nixos gdm-Xorg-:0[544]: : CommandLine Error: Option 'no-x86-call-frame-opt' registered more than once!
```

It might be a problem triggered by llvm 3.6.2 -> 3.7.0. Notice that:

```
# nix-store -qR /run/opengl-driver|grep mesa
/nix/store/3s22ks02pqd2s1kgi9lbyjnc8arrjndc-mesa-noglu-11.0.5
/nix/store/8ajx9qy0wmjxkr8034k4apdr0mi5r9xh-mesa-noglu-11.0.5-drivers
/nix/store/h3ywnkhxdrbgqzdl7bp5sj8i9aa2m232-mesa-noglu-11.0.5
/nix/store/1zpr85cc413j0fvym842cxx5x3pflhjs-mesa-drivers+txc-11.0.5
```

Shows `mesa-noglu` twice, which might be registering some kind of plugins with llvm, which now triggers this new error.

Could it be? If anybody knows please tell before I dive fixing this duplicated reference to mesa.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11467
