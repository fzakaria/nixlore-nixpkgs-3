From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: 2018.12.1 -> 2019.6.22090
Date: Fri, 31 May 2019 02:29:57 +0000
Message-ID: <55149.rc289238960@nixpkgs.nixlore.dev>
In-Reply-To: <55149.patch.a8b31a14b1ab@nixpkgs.nixlore.dev>
References: <55149@nixpkgs.nixlore.dev> <55149.patch.a8b31a14b1ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55149#discussion_r289238960
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
> @@ -14,16 +14,48 @@ assert ctagsUseFixed -> null != ctags;
> [...]
> +  }."${arch}";
> +
> +  # version is languageServerVersion in the package.json
> +  languageServer = extractNuGet rec {
> +    name = "Python-Language-Server";
> +    version = "0.2.82";
> +
> +    src = fetchurl {

@worldofpeace : My understanding as to why `fetchNuGet` is not used is that there is no official standalone release yet as mentioned in [Add installation instructions to README · Issue #953 · microsoft/python-language-server](https://github.com/microsoft/python-language-server/issues/953#issuecomment-483067448).

 >  We do not provide official downloads for the installation yet (although download URLs are not secret but they can change). So it is recommended for clients to build their own. One of the reasons is that build we use is only tested with VS Code.

It is also **not possible** (yet) to build this be ourselves as *xbuild* is officially deprecated in favor of `msbuild` (see [Mono 5.0.0 Release Notes | Mono](https://www.mono-project.com/docs/about-mono/releases/5.0.0/#msbuild)) and does not meet the minimal requirement of this project (tried it myself).

Adding support for `msbuild` (even borrowed from debian) is an unfinished process:

 -  [mono50 doesn't include msbuild · Issue #29817 · NixOS/nixpkgs](https://github.com/NixOS/nixpkgs/issues/29817)
 -  [msbuild: init at 15.6 by leo60228 · Pull Request #43680 · NixOS/nixpkgs](https://github.com/NixOS/nixpkgs/pull/43680)
 -  [msbuild: init at 15.8 by leo60228 · Pull Request #50842 · NixOS/nixpkgs](https://github.com/NixOS/nixpkgs/pull/50842)
 
So to me, what's has been done here is fine for the time being.
