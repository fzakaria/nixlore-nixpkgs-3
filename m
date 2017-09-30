From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipse-plugin-vrapper: init at 0.72.0
Date: Sat, 30 Sep 2017 10:50:23 +0000
Message-ID: <29948.rc142003709@nixpkgs.nixlore.dev>
In-Reply-To: <29948.patch.2a80d560bffa@nixpkgs.nixlore.dev>
References: <29948@nixpkgs.nixlore.dev> <29948.patch.2a80d560bffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29948#discussion_r142003709
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -447,6 +447,27 @@ rec {
> [...]
> +    date = "20170311";
> +
> +    src = fetchzip {
> +      stripRoot = false;
> +      url = "https://github.com/${owner}/${repo}/releases/download/${version}/vrapper_${version}_${date}.zip";
> +      sha256 = "0nyirf6km97q211cxfy01kidxac20m8ba3kk9xj73ykrhsk3cxjp";
> +
> +      meta = with stdenv.lib; {

Move the meta block outside of `src`.
