From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: 2018.12.1 -> 2019.6.22090
Date: Fri, 31 May 2019 02:08:25 +0000
Message-ID: <55149.rc289235671@nixpkgs.nixlore.dev>
In-Reply-To: <55149.patch.a8b31a14b1ab@nixpkgs.nixlore.dev>
References: <55149@nixpkgs.nixlore.dev> <55149.patch.a8b31a14b1ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55149#discussion_r289235671
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
> @@ -14,16 +14,48 @@ assert ctagsUseFixed -> null != ctags;
> [...]
> +
> +  languageServerSha256 = {
> +    "linux-x64" = "0mqjl3l1zk1zd7n0rrb2vdsrx6czhl4irdm4j5jishg9zp03gkkd";
> +    "osx-x64" = "1csq8q8fszv9xk9qiabg12zybxnzn8y2jsnvjrlg4b8kvm63sz40";
> +  }."${arch}";
> +
> +  # version is languageServerVersion in the package.json
> +  languageServer = extractNuGet rec {

I believe what was meant by @worldofpeace in his review of the preceding incarnation of this PR was that it would be preferable that `languageServer` be moved in its own file (as it can be used by other packages) and taken as input.

This would indeed remove most of the complexity as the added build inputs are to my understanding meant only for the download, extraction and automated patchelf-ing of the language server:

`stdenv, fetchurl, extractNuGet, icu, curl, openssl, lttng-ust, autoPatchelfHook`

The `extractNuGet` utility could then be moved out of of the extension sub folder as well to be potentially used by others.

This is however merely a recommendation as it could indeed be done later as the need arises.
