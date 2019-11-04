From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Do Not Merge [yet]] Update jupyterlab
Date: Mon, 04 Nov 2019 02:27:52 +0000
Message-ID: <67423.rc341890851@nixpkgs.nixlore.dev>
In-Reply-To: <67423.patch.8b0d8d650ff1@nixpkgs.nixlore.dev>
References: <67423@nixpkgs.nixlore.dev> <67423.patch.8b0d8d650ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67423#discussion_r341890851
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4117,6 +4117,16 @@ in
>  
>    jupyter-kernel = callPackage ../applications/editors/jupyter/kernel.nix { };
>  
> +  inherit (
> +    let pythonPkgs = python3.pkgs.overrideScope' (self: super: {

This is no longer necessary now that nixpkgs is on jsonschema-3.1
