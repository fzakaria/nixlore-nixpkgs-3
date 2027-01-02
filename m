From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.qc71_laptop: install module through modules_install
Date: Sat, 02 Jan 2027 02:18:29 +0000
Message-ID: <588440.rc5120153415@nixpkgs.nixlore.dev>
In-Reply-To: <588440.patch.ea6486b82f43@nixpkgs.nixlore.dev>
References: <588440@nixpkgs.nixlore.dev> <588440.patch.ea6486b82f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588440#discussion_r5120153415
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102021829.zsKIkpm8vTlnBXmro8SZh-O56Y8w8C2DsbNIUfiRbbQ@z>

> diff --git a/pkgs/os-specific/linux/qc71_laptop/default.nix b/pkgs/os-specific/linux/qc71_laptop/default.nix
> @@ -44,5 +51,6 @@ stdenv.mkDerivation rec {
>        lucasfa
>      ];
>      platforms = [ "x86_64-linux" ];
> +    broken = kernel.kernelOlder "6.6";

Non-blocking: I sent up a [PR](https://github.com/pobrn/qc71_laptop/pull/27) uptream fixing the build in 6.1.
Feel free to fast-forward/cherry-pick [this commit](https://github.com/LucasFA/nixpkgs/commit/1c6220efcd28c1d5fce1c1de6f9a7e2c48fda5c1) on top of this PR.
