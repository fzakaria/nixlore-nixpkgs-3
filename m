From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.odoc: fix resolution of odoc.css
Date: Fri, 28 Sep 2018 09:18:43 +0000
Message-ID: <47458.c425375860@nixpkgs.nixlore.dev>
In-Reply-To: <47458@nixpkgs.nixlore.dev>
References: <47458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47458#issuecomment-425375860
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47458&attempt_id=0540f902-7f5d-4479-9cb8-606e4d41cb4c)

Attempted: ocamlPackages.odoc

Partial log (click to expand)
```
As a result, the rule is currently ignored, however this will become an error in the future.
To keep the current behavior and get rid of this warning, add a field (fallback) to the rule.
installing
Processing file odoc.install as odoc.
post-installation fixup
moving /nix/store/vmjsi19d5a6bddr1fb69yw3r5g1g9pyk-ocaml4.06.1-odoc-1.2.0/doc to /nix/store/vmjsi19d5a6bddr1fb69yw3r5g1g9pyk-ocaml4.06.1-odoc-1.2.0/share/doc
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vmjsi19d5a6bddr1fb69yw3r5g1g9pyk-ocaml4.06.1-odoc-1.2.0/lib  /nix/store/vmjsi19d5a6bddr1fb69yw3r5g1g9pyk-ocaml4.06.1-odoc-1.2.0/bin
patching script interpreter paths in /nix/store/vmjsi19d5a6bddr1fb69yw3r5g1g9pyk-ocaml4.06.1-odoc-1.2.0
/nix/store/vmjsi19d5a6bddr1fb69yw3r5g1g9pyk-ocaml4.06.1-odoc-1.2.0
```
