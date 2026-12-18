From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_syncthingtray:_2.1.7_=E2=86=92_2.1.10?=
Date: Fri, 18 Dec 2026 07:30:56 +0000
Message-ID: <601889.rc4974266967@nixpkgs.nixlore.dev>
In-Reply-To: <601889.patch.a8721caf363e@nixpkgs.nixlore.dev>
References: <601889@nixpkgs.nixlore.dev> <601889.patch.a8721caf363e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601889#discussion_r4974266967
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtutilities/default.nix b/pkgs/development/libraries/qtutilities/default.nix
> @@ -10,15 +11,26 @@
> [...]
> +    # https://github.com/Martchus/qtutilities/pull/18
> +    (fetchpatch {
> +      name = "fix-quick-controls-style-module-name.patch";
> +      url = "https://github.com/Martchus/qtutilities/commit/4ab34adf6d8ab95cce2c49bf4ee3478eb9981fae.diff";
> +      hash = "sha256-w4fD73eiDZMy2iZtDykAAdI0GT4/9PptCxbiQPX5ZP4=";
> +    })
> +  ];
> +

Looks like the `.diff` and `.patch` URLs do not produce diffs against the same base: `index b22eac3..531000d` for the former and `index d015732..2bfca0e` for the latter. The pinned hash matches the normalised `.patch` but not the `.diff` URL pinned here. I guess it worked only because it was already present in the local cache? That would explain the mismatch (issue https://github.com/NixOS/nixpkgs/issues/603171, fix https://github.com/NixOS/nixpkgs/pull/603194, backport https://github.com/NixOS/nixpkgs/pull/604084)
