From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: fix rpath for native modules
Date: Sun, 23 Dec 2018 21:12:13 +0000
Message-ID: <52419.rc243775939@nixpkgs.nixlore.dev>
In-Reply-To: <52419.rc243774897@nixpkgs.nixlore.dev>
References: <52419@nixpkgs.nixlore.dev> <52419.rc243774897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52419#discussion_r243775939
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
> @@ -79,19 +73,8 @@ in
> [...]
> -        $out/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
> -
> -      patchelf \
> -        --set-rpath "${rpath}" \
> -        "$out/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/\
> -      keymapping.node"
> +      wrapProgram $out/lib/vscode/${executableName} \
> +        --prefix LD_LIBRARY_PATH : ${atomEnv.libPath}

If so you can add those manually: https://github.com/NixOS/nixpkgs/pull/50596/files#diff-cdcfceb5de8d7eaedeec7ca699f6b918R15
This is still better then adding all libraries to LD_LIBRARY_PATH because some other programs that are started by vscode might break if incompatible libraries are preloaded.
