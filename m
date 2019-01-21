From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 15:51:52 +0000
Message-ID: <54425.rc249500336@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc249497994@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc249497994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249500336
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sr-ht/core.nix b/pkgs/applications/version-management/sr-ht/core.nix
> @@ -0,0 +1,70 @@
> [...]
> +  node_modules = fetchNodeModules {
> +    src = "${src}/srht";
> +    nodejs = nodejs-11_x;
> +    sha256 = "0axl50swhcw8llq8z2icwr4nkr5qsw2riih0a040f9wx4xiw4p6p";
> +  };
> +
> +  patches = [
> +    ./npm.patch

`npm.patch` is suppose to remove the code that calls `npm i` since the derivation doesn't have network access, `node_modules` are fetched through `fetchNodeModules`.
