From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extension-ms-vscode-cpptools: Init at 0.12.3
Date: Thu, 31 Aug 2017 22:20:29 +0000
Message-ID: <28782.rc136462476@nixpkgs.nixlore.dev>
In-Reply-To: <28782.rc136252515@nixpkgs.nixlore.dev>
References: <28782@nixpkgs.nixlore.dev> <28782.rc136252515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28782#discussion_r136462476
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/cpptools/default.nix b/pkgs/misc/vscode-extensions/cpptools/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +      mkdir -p "$out/bin"
> +      find . -mindepth 1 -maxdepth 1 | xargs cp -a -t "$out/bin"
> +    '';
> +  };
> +
> +  cpptoolsJsonFile = fetchurl {
> +    name = "cpptools.json";
> +    url = https://go.microsoft.com/fwlink/?linkid=852750;

Same as above. Resolves to <https://download.visualstudio.microsoft.com/download/pr/11070848/7b97d6724d52cae8377c61bb4601c989/cpptools.json>.

Will update the branch with changed urls.
