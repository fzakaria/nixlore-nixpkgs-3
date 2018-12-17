From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: fix rpath for native modules
Date: Mon, 17 Dec 2018 03:58:32 +0000
Message-ID: <52419.rc242020659@nixpkgs.nixlore.dev>
In-Reply-To: <52419.patch.351306304935@nixpkgs.nixlore.dev>
References: <52419@nixpkgs.nixlore.dev> <52419.patch.351306304935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52419#discussion_r242020659
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
> @@ -84,14 +85,8 @@ in
> [...]
> -        --set-rpath "${rpath}" \
> -        $out/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
> -
> -      patchelf \
> -        --set-rpath "${rpath}" \
> -        "$out/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/\
> -      keymapping.node"
> +      find $out/lib/vscode/resources/app/node_modules.asar.unpacked -type f -name "*.node" \

Should I expand this to every module instead of using find? Most of the native node modules need to be patched with `libstdc++.so.6`.
