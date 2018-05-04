From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: add yarnpkg binary to outputs and use nodejs dependency
Date: Fri, 04 May 2018 18:28:13 +0000
Message-ID: <35063.rc186177314@nixpkgs.nixlore.dev>
In-Reply-To: <35063.rc186031722@nixpkgs.nixlore.dev>
References: <35063@nixpkgs.nixlore.dev> <35063.rc186031722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35063#discussion_r186177314
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default-v6.nix b/pkgs/development/node-packages/default-v6.nix
> @@ -44,6 +44,16 @@ nodePackages // {
> [...]
>    });
>  
> +  yarn = nodePackages.yarn.overrideAttrs (oldAttrs: {
> +    src = pkgs.fetchFromGitHub {
> +      owner = "yarnpkg";
> +      repo = "yarn";
> +      rev = "v${oldAttrs.version}";
> +      sha256 = "1h1qcgyx53hxkmg1z34k9b8gc3w0l670mb3jgmqlcbs6vjlqxbr8";

It would need to be updated like any other package, which is not ideal.
