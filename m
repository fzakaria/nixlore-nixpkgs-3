From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] git-toolbelt, jedit, mathmod, projectlibre, trimage: enable strictDeps and structuredAttrs
Date: Tue, 22 Dec 2026 14:49:33 +0000
Message-ID: <605502.rc5018998992@nixpkgs.nixlore.dev>
In-Reply-To: <605502.patch.2b6c71f74073@nixpkgs.nixlore.dev>
References: <605502@nixpkgs.nixlore.dev> <605502.patch.2b6c71f74073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605502#discussion_r5018998992
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-toolbelt/package.nix b/pkgs/by-name/gi/git-toolbelt/package.nix
> @@ -18,9 +19,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
>    nativeBuildInputs = [ makeWrapper ];
>  
>    buildInputs = [

Instead of doing `lib.remove`, we could just separate the list into `buildInputs` (which contains only bash). And `extraRuntimePrograms` which contains the other two. And then we could use this second list in `makeBinPath`
