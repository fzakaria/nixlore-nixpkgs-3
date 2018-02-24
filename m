From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geeqie: 1.3 -> 1.4
Date: Sat, 24 Feb 2018 15:12:16 +0000
Message-ID: <35462.rc170423558@nixpkgs.nixlore.dev>
In-Reply-To: <35462.patch.a3f856b85dba@nixpkgs.nixlore.dev>
References: <35462@nixpkgs.nixlore.dev> <35462.patch.a3f856b85dba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35462#discussion_r170423558
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/geeqie/default.nix b/pkgs/applications/graphics/geeqie/default.nix
> @@ -1,23 +1,24 @@
> [...]
>    src = fetchurl {
>      url = "http://geeqie.org/${name}.tar.xz";
> -    sha256 = "0gzc82sy66pbsmq7lnmq4y37zqad1zfwfls3ik3dmfm8s5nmcvsb";
> +    sha256 = "0ciygvcxb78pqg59r6p061mkbpvkgv2rv3r79j3kgv3kalb3ln2w";
>    };
>  
> -  preConfigure = "./autogen.sh";
> +  # Do not build the changelog as this requires markdown.

It looks like it i more of because a missing file: https://github.com/BestImageViewer/geeqie/issues/568 If markdown is missing, `README.html` generation is just skipped.
