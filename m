From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Spacy
Date: Wed, 14 Mar 2018 18:16:52 +0000
Message-ID: <36899.rc174561088@nixpkgs.nixlore.dev>
In-Reply-To: <36899.patch.22fdb0bd9df0@nixpkgs.nixlore.dev>
References: <36899@nixpkgs.nixlore.dev> <36899.patch.22fdb0bd9df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36899#discussion_r174561088
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
> @@ -3,53 +3,68 @@
> [...]
> -    rev = "v${version}";
> -    sha256 = "0v3bmmar31a6968y4wl0lmgnc3829l2mnwd8s959m4pqw1y1w648";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1ihkhflhyz67bp73kfjqfrbcgdxi2msz5asbrh0pkk590c4vmms5";
>    };
>  
> +  preBuild = ''

`prePatch`
