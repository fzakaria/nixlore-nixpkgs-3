From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix keymapping.node rpath
Date: Tue, 24 Jul 2018 12:42:37 +0000
Message-ID: <44043.rc204739092@nixpkgs.nixlore.dev>
In-Reply-To: <44043.rc204693325@nixpkgs.nixlore.dev>
References: <44043@nixpkgs.nixlore.dev> <44043.rc204693325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44043#discussion_r204739092
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
> @@ -82,6 +82,11 @@ in
>          --set-rpath "${rpath}" \
>          $out/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
>  
> +      patchelf \
> +        --set-rpath "${rpath}" \
> +        "$out/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/\
> +      keymapping.node"

It seems that way, the error occurs also with 1.23.0 and disappears after this change. I made another PR against the release branch, #44055.
