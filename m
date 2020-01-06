From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Remove bison2
Date: Mon, 06 Jan 2020 19:03:13 +0000
Message-ID: <77051.rc363434864@nixpkgs.nixlore.dev>
In-Reply-To: <77051.patch.bff748bacb62@nixpkgs.nixlore.dev>
References: <77051@nixpkgs.nixlore.dev> <77051.patch.bff748bacb62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77051#discussion_r363434864
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ike/default.nix b/pkgs/applications/networking/ike/default.nix
> @@ -28,6 +28,11 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ cmake flex bison makeWrapper ];
>    buildInputs = [ openssl libedit qt4 nettools iproute ];
>  
> +  postPatch= ''

This irks me:

```suggestion
  postPatch = ''
```
