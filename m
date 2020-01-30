From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpxsee: enable on darwin
Date: Thu, 30 Jan 2020 00:33:44 +0000
Message-ID: <78758.rc372706140@nixpkgs.nixlore.dev>
In-Reply-To: <78758.patch.581f28ef3c9b@nixpkgs.nixlore.dev>
References: <78758@nixpkgs.nixlore.dev> <78758.patch.581f28ef3c9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78758#discussion_r372706140
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpxsee/default.nix b/pkgs/applications/misc/gpxsee/default.nix
> @@ -18,6 +18,12 @@ mkDerivation rec {
>      lrelease lang/*.ts
>    '';
>  
> +  postInstall = stdenv.lib.optionalString stdenv.isDarwin ''

```suggestion
  postInstall = lib.optionalString stdenv.isDarwin ''
```
