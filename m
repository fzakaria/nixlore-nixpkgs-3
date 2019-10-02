From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs-11_x: remove
Date: Wed, 02 Oct 2019 15:21:32 +0000
Message-ID: <70256.rc330614143@nixpkgs.nixlore.dev>
In-Reply-To: <70256.patch.594378ceeab6@nixpkgs.nixlore.dev>
References: <70256@nixpkgs.nixlore.dev> <70256.patch.594378ceeab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70256#discussion_r330614143
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/core.nix b/pkgs/applications/version-management/sourcehut/core.nix
> @@ -16,7 +16,7 @@ buildPythonPackage rec {
>  
>    node_modules = fetchNodeModules {
>      src = "${src}/srht";
> -    nodejs = nodejs-11_x;
> +    nodejs = nodejs;
>      sha256 = "0axl50swhcw8llq8z2icwr4nkr5qsw2riih0a040f9wx4xiw4p6p";

The hash probably changes with different Node.js versions so it would be better to pin it to a certain release and change it everytime the version reaches EOL.
