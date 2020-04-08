From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rust-analyzer: init at unstable-2020-03-09
Date: Wed, 08 Apr 2020 14:08:08 +0000
Message-ID: <77752.rc405553221@nixpkgs.nixlore.dev>
In-Reply-To: <77752.patch.8318c36a4b1d@nixpkgs.nixlore.dev>
References: <77752@nixpkgs.nixlore.dev> <77752.patch.8318c36a4b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77752#discussion_r405553221
X-GitHub-Login: Mic92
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

Can you move this to nixpkgs/pkgs/development/node-packages/node-packages-v10.json to share common dependencies? It is also possible to specify github repositories there.
