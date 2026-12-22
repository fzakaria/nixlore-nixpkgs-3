From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-backgroundremoval: fix build on darwin
Date: Tue, 22 Dec 2026 10:22:54 +0000
Message-ID: <605938.rc5015432310@nixpkgs.nixlore.dev>
In-Reply-To: <605938.rc5015341137@nixpkgs.nixlore.dev>
References: <605938@nixpkgs.nixlore.dev> <605938.rc5015341137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605938#discussion_r5015432310
X-GitHub-Login: iedame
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

The substitution does run on every platform, but it doesn't change anything on Linux, since both `WIN32` and `APPLE` are false there. We could limit it to darwin, but if upstream changes that line later, we will only catch it if testing on darwin on each update or looking at Hydra failures.

I'm fine either way, but I usually prefer to have those things easier to catch instead of going unnoticed. Unfortunately the update bot only checks x86_64-linux, which is how the 2.1.0 update broke darwin.
