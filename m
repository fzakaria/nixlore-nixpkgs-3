From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: fix web login
Date: Thu, 19 Dec 2019 20:29:34 +0000
Message-ID: <76056.rc360098110@nixpkgs.nixlore.dev>
In-Reply-To: <76056.patch.c379dc736ee9@nixpkgs.nixlore.dev>
References: <76056@nixpkgs.nixlore.dev> <76056.patch.c379dc736ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76056#discussion_r360098110
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -95,9 +95,28 @@ in mkDerivation {
> [...]
>  
> -    ln -s $out/share/zoom-us/zoom $out/bin/zoom-us
> +
> +    # Do the manual Qt wrapping, because existing hook doesn't support our usecase
> +    qtWrapperArgs+=(--prefix XDG_DATA_DIRS : "$out/share/zoom-us")
> +
> +    find "$out/share/zoom-us" ! -type d -executable -print0 | while IFS= read -r -d "" file; do
> +      patchelf --print-interpreter "$file" >/dev/null 2>&1 || continue

doesn't autoPatchelfHook make this unneeded?
