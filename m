From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: Improve usage on macOS and Windows
Date: Fri, 06 Sep 2019 20:51:33 +0000
Message-ID: <67870.rc321905809@nixpkgs.nixlore.dev>
In-Reply-To: <67870.patch.c43a0e3a19e3@nixpkgs.nixlore.dev>
References: <67870@nixpkgs.nixlore.dev> <67870.patch.c43a0e3a19e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67870#discussion_r321905809
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/remind/default.nix b/pkgs/tools/misc/remind/default.nix
> @@ -21,6 +21,14 @@ in stdenv.mkDerivation {
>    nativeBuildInputs = optional tkremind makeWrapper;
>    propagatedBuildInputs = tclLibraries;
>  
> +  patchPhase = ''

Actually this should be put in postPatch below. Otherwise you end up overriding any patch files that were provided.
