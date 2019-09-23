From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.idea-community: add darwin support
Date: Mon, 23 Sep 2019 08:56:33 +0000
Message-ID: <64467.rc327007761@nixpkgs.nixlore.dev>
In-Reply-To: <64467.patch.01f0c10ba229@nixpkgs.nixlore.dev>
References: <64467@nixpkgs.nixlore.dev> <64467.patch.01f0c10ba229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64467#discussion_r327007761
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/common.nix b/pkgs/applications/editors/jetbrains/common.nix
> @@ -28,7 +28,7 @@ with stdenv; lib.makeOverridable mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper patchelf p7zip unzip ];
>  
> -  patchPhase = ''
> +  patchPhase = if stdenv.hostPlatform.system == "x86_64-darwin" then "" else ''

```suggestion
  patchPhase = optionalString (!stdenv.isDarwin) ''
```
