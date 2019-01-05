From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edbrowse: Fix compilation against newer libcurl
Date: Sat, 05 Jan 2019 09:25:58 +0000
Message-ID: <53429.rc245472436@nixpkgs.nixlore.dev>
In-Reply-To: <53429.patch.53964dce7f23@nixpkgs.nixlore.dev>
References: <53429@nixpkgs.nixlore.dev> <53429.patch.53964dce7f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53429#discussion_r245472436
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/edbrowse/default.nix b/pkgs/applications/editors/edbrowse/default.nix
> @@ -2,7 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    name = "edbrowse-${version}";
> -  version = "3.7.4";
> +  # Until edbrowse has a release containing
> +  # https://github.com/CMB/edbrowse/commit/5d2b9e21fdf019f461ebe62738d615428d5db963

Wouldn't it be sufficient to grab and apply this single commit with `fetchpatch`?
