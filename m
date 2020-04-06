From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Cross compilation fixes [april 2020]
Date: Mon, 06 Apr 2020 18:28:25 +0000
Message-ID: <84415.rc404300648@nixpkgs.nixlore.dev>
In-Reply-To: <84415.rc404172998@nixpkgs.nixlore.dev>
References: <84415@nixpkgs.nixlore.dev> <84415.rc404172998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84415#discussion_r404300648
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -88,7 +90,7 @@ stdenv.mkDerivation {
>  
>    makeFlags = [
>      "prefix=\${out}"
> -    "SHELL_PATH=${stdenv.shell}"
> +    "SHELL_PATH=${if (stdenv.hostPlatform != stdenv.buildPlatform) then "/bin/sh" else stdenv.shell}"

Yeah if it is about the old vs new version of the code (stateful) I like to put in the commit message, but if it is about the new version of the code alone, I rather it be a comment.

Comments have a prayer of being edited to stay up to date :), but commit messages only describe a moment in time.
