From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: teach about nix's include path
Date: Wed, 13 Nov 2019 14:43:39 +0000
Message-ID: <73345.rc345797465@nixpkgs.nixlore.dev>
In-Reply-To: <73345.patch.a10ef1aa4fe6@nixpkgs.nixlore.dev>
References: <73345@nixpkgs.nixlore.dev> <73345.patch.a10ef1aa4fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73345#discussion_r345797465
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clang-tools/default.nix b/pkgs/development/tools/clang-tools/default.nix
> @@ -13,15 +13,20 @@ in stdenv.mkDerivation {
> [...]
> +
> +    export clang=${clang}
> +    substituteAll ${./wrapper} $out/bin/clangd
> +    chmod +x $out/bin/clangd
>      for tool in \
>        clang-apply-replacements \
>        clang-check \
>        clang-format \

Should we skip this one from being wrapped?
