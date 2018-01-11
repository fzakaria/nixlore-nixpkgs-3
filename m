From: "dzabraev" <dzabraev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diff_cover: init at 1.0.2
Date: Thu, 11 Jan 2018 13:01:36 +0000
Message-ID: <33715.rc160951257@nixpkgs.nixlore.dev>
In-Reply-To: <33715.rc160889836@nixpkgs.nixlore.dev>
References: <33715@nixpkgs.nixlore.dev> <33715.rc160889836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33715#discussion_r160951257
X-GitHub-Login: dzabraev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -22660,6 +22660,13 @@ EOF
>    voluptuous = callPackage ../development/python-modules/voluptuous { };
>  
>    pysigset = callPackage ../development/python-modules/pysigset { };
> +
> +  jinja2_pluralize = callPackage ../development/python-modules/jinja2_pluralize { };

Should be order by derivation name or by attribute name?
I still does not understand what you want because the attribute set doesn't have lexicographical order...

If i put this attribute near line 9493 (near jinja package) will it be ok?
