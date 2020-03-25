From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fix redirected urls (again)
Date: Wed, 25 Mar 2020 20:15:57 +0000
Message-ID: <82993.rc398140880@nixpkgs.nixlore.dev>
In-Reply-To: <82993.patch.5b49816cf4d1@nixpkgs.nixlore.dev>
References: <82993@nixpkgs.nixlore.dev> <82993.patch.5b49816cf4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82993#discussion_r398140880
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/flpsed/default.nix b/pkgs/applications/editors/flpsed/default.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with stdenv.lib; {
>      description = "WYSIWYG PostScript annotator";
> -    homepage = http://flpsed.org/flpsed.html;
> +    homepage = https://flpsed.org/flpsed.html;

```suggestion
    homepage = "https://flpsed.org/flpsed.html";
```
