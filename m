From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: 2018.12.1 -> 2019.6.22090
Date: Fri, 31 May 2019 02:10:44 +0000
Message-ID: <55149.rc289236019@nixpkgs.nixlore.dev>
In-Reply-To: <55149.patch.a8b31a14b1ab@nixpkgs.nixlore.dev>
References: <55149@nixpkgs.nixlore.dev> <55149.patch.a8b31a14b1ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55149#discussion_r289236019
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
> @@ -34,8 +66,14 @@ vscode-utils.buildVscodeMarketplaceExtension {
> [...]
> +    mkdir -p "$out/$installPrefix/languageServer.${languageServer.version}"
> +    cp -R --no-preserve=ownership ${languageServer}/* "$out/$installPrefix/languageServer.${languageServer.version}"
> +    chmod -R +wx "$out/$installPrefix/languageServer.${languageServer.version}"
> +  '';
> +
> +  meta = with lib; {
> +    license = licenses.mit;
> +    maintainers = [ maintainers.jraygauthier ];

You might want to add yourself as a maintainer ;)
