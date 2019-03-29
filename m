From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gandom-fonts: init at v0.6
Date: Fri, 29 Mar 2019 02:15:16 +0000
Message-ID: <58493.rc270261191@nixpkgs.nixlore.dev>
In-Reply-To: <58493.patch.d0a942ba4104@nixpkgs.nixlore.dev>
References: <58493@nixpkgs.nixlore.dev> <58493.patch.d0a942ba4104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58493#discussion_r270261191
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/gandom-fonts/default.nix b/pkgs/data/fonts/gandom-fonts/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "gandom-fonts";

`name` is of the form `PackageName-Version`, you might mean `pname` here
```suggestion
  pname = "gandom-fonts";
```
