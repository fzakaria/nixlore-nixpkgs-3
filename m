From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Criterion package
Date: Sun, 24 Feb 2019 18:38:54 +0000
Message-ID: <44911.rc259634214@nixpkgs.nixlore.dev>
In-Reply-To: <44911.patch.fe6912ecf3fa@nixpkgs.nixlore.dev>
References: <44911@nixpkgs.nixlore.dev> <44911.patch.fe6912ecf3fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44911#discussion_r259634214
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/csptr/default.nix b/pkgs/development/libraries/csptr/default.nix
> @@ -0,0 +1,21 @@
> +{stdenv, fetchFromGitHub, cmake} :
> +
> +stdenv.mkDerivation {
> +  name = "csptr-2.0.4";
> +  src = fetchFromGitHub {
> +    owner = "Snaipe";
> +    repo = "libcsptr";
> +    rev = "82d3b1beafe7ed9f13f75e0d3367c60205e10f27";

```suggestion
    rev = "v${version}";
```
