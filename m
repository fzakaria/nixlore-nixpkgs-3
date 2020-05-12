From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils: customize accepts alternate {g}vimExecutable value
Date: Tue, 12 May 2020 22:19:41 +0000
Message-ID: <87639.rc424066733@nixpkgs.nixlore.dev>
In-Reply-To: <87639.patch.b6a3f8d2cde3@nixpkgs.nixlore.dev>
References: <87639@nixpkgs.nixlore.dev> <87639.patch.b6a3f8d2cde3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87639#discussion_r424066733
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
> @@ -399,9 +399,11 @@ rec {
> [...]
>        gvimExecutableName ? (lib.concatStrings [ "g" name ]),
> +      vimExecutable ? "vim",
> +      gvimExecutable ? "gvim",
>      }: vimWithRC {
> -      vimExecutable = "${vim}/bin/vim";
> -      gvimExecutable = "${vim}/bin/gvim";
> +      vimExecutable = "${vim}/bin/${vimExecutable}";
> +      gvimExecutable = "${vim}/bin/${gvimExecutable}";

```suggestion
      vimExecutable = "${vim}/bin/${vimExecutableName}";
      gvimExecutable = "${vim}/bin/${gvimExecutableName}";
```
