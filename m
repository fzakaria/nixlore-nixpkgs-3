From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.PyLD: fix behavior to terminate generators
Date: Tue, 19 Nov 2019 10:46:40 +0000
Message-ID: <73599.rc347852632@nixpkgs.nixlore.dev>
In-Reply-To: <73599.patch.271da09326c2@nixpkgs.nixlore.dev>
References: <73599@nixpkgs.nixlore.dev> <73599.patch.271da09326c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73599#discussion_r347852632
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/PyLD/default.nix b/pkgs/development/python-modules/PyLD/default.nix
> @@ -29,6 +29,13 @@ buildPythonPackage {
>      sha256 = "1bmpz4s6j7by6l45wwxy7dn7hmrhxc26kbx2hbfy41x29vbjg6j9";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/digitalbazaar/pyld/pull/93.diff";

Please use the specific commit patch
```suggestion
      url = "https://github.com/digitalbazaar/pyld/commit/ec4bd907b7fbd566e1f6c76d09676e4900e3dcd0.patch";
```
