From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.html5-parser: 0.5.0 -> 0.5.1
Date: Mon, 28 Dec 2026 20:19:59 +0000
Message-ID: <607914.rc5078430706@nixpkgs.nixlore.dev>
In-Reply-To: <607914.patch.2a675a74f83f@nixpkgs.nixlore.dev>
References: <607914@nixpkgs.nixlore.dev> <607914.patch.2a675a74f83f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607914#discussion_r5078430706
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201959.yr6CWplOnTazmW3gUHfQZo3sPHUHYTIRdmavXEbvVqs@z>

> diff --git a/pkgs/development/python-modules/html5-parser/default.nix b/pkgs/development/python-modules/html5-parser/default.nix
> @@ -8,25 +8,28 @@
> [...]
> -  format = "setuptools";
> +  version = "0.5.1";
> +  pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "kovidgoyal";
>      repo = "html5-parser";
>      tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
