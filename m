From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-backgroundremoval: fix build on darwin
Date: Tue, 22 Dec 2026 10:15:56 +0000
Message-ID: <605938.rc5015341137@nixpkgs.nixlore.dev>
In-Reply-To: <605938.patch.fe741df79206@nixpkgs.nixlore.dev>
References: <605938@nixpkgs.nixlore.dev> <605938.patch.fe741df79206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605938#discussion_r5015341137
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-backgroundremoval/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-backgroundremoval/package.nix
> @@ -21,35 +17,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      hash = "sha256-Otx9vd++2n2wl0kjnPIGUAOGnzs7DWtkRG3MwWzpmiY=";
>    };
>  
> +  # On macOS, use our obs-studio and Qt instead of vendored and downloaded ones.
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "if(WIN32 OR APPLE)" "if(WIN32)"
> +  '';

would this not affect all versions? wouldn't it be better to make the postpath depend on isDarwin or something?
