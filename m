From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rust-analyzer: init at unstable-2020-03-09
Date: Thu, 09 Apr 2020 09:58:45 +0000
Message-ID: <77752.rc406093459@nixpkgs.nixlore.dev>
In-Reply-To: <77752.rc405553221@nixpkgs.nixlore.dev>
References: <77752@nixpkgs.nixlore.dev> <77752.rc405553221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77752#discussion_r406093459
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/rust-analyzer/default.nix b/pkgs/misc/vscode-extensions/rust-analyzer/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +let
> +  pname = "rust-analyzer";
> +  publisher = "matklad";
> +
> +  # Follow the unstable version of rust-analyzer, since the extension is not stable yet.
> +  inherit (rust-analyzer) version;
> +
> +  vsix = (import ./node-composition.nix {

@Mic92 
I saw the syntax is like `{"npm2nix": "git://github.com/NixOS/npm2nix.git#5.12.0"}`.  But is there any way to specify **a sub-directory** of github repository as the package root in `node-packages-v*.json`? The `package.json` is [under `editors/code`](https://github.com/rust-analyzer/rust-analyzer/tree/master/editors/code).
