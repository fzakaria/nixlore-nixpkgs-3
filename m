From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipse-plugin-vrapper: init at 0.72.0
Date: Sat, 30 Sep 2017 10:49:22 +0000
Message-ID: <29948.rc142003698@nixpkgs.nixlore.dev>
In-Reply-To: <29948.patch.2a80d560bffa@nixpkgs.nixlore.dev>
References: <29948@nixpkgs.nixlore.dev> <29948.patch.2a80d560bffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29948#discussion_r142003698
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -447,6 +447,27 @@ rec {
> [...]
> +    src = fetchzip {
> +      stripRoot = false;
> +      url = "https://github.com/${owner}/${repo}/releases/download/${version}/vrapper_${version}_${date}.zip";
> +      sha256 = "0nyirf6km97q211cxfy01kidxac20m8ba3kk9xj73ykrhsk3cxjp";
> +
> +      meta = with stdenv.lib; {
> +        homepage = "https://github.com/vrapper/vrapper";
> +        description = "Vrapper is an Eclipse plugin which acts as a wrapper for Eclipse text editors to provide a Vim-like input scheme for moving around and editing text";

Description should not start with the package name.
