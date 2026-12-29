From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: 26.04 -> 26.12
Date: Tue, 29 Dec 2026 14:30:59 +0000
Message-ID: <608936.rc5086992096@nixpkgs.nixlore.dev>
In-Reply-To: <608936.patch.8809e7abd392@nixpkgs.nixlore.dev>
References: <608936@nixpkgs.nixlore.dev> <608936.patch.8809e7abd392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608936#discussion_r5086992096
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229143059.MEU-F4XQ1FRcofWtA8XFmBFLVgxZcB1eyXYC88CPMsY@z>

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -47,16 +48,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        --replace-fail 'niri' "$out/bin/niri"

This now also patches a comment in the file.


```suggestion
      --replace-fail 'ExecStart=niri' "ExecStart=$out/bin/niri"
```
