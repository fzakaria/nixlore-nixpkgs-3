From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: add yarnpkg binary to outputs and use nodejs dependency
Date: Fri, 04 May 2018 09:30:12 +0000
Message-ID: <35063.rc186031722@nixpkgs.nixlore.dev>
In-Reply-To: <35063.patch.b214b7ef5ec7@nixpkgs.nixlore.dev>
References: <35063@nixpkgs.nixlore.dev> <35063.patch.b214b7ef5ec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35063#discussion_r186031722
X-GitHub-Login: Mic92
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

How do you plan to keep this checksum up-to-date when `node-packages-v6.nix` is updated automatically?
