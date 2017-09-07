From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scitools: init at 0.9.0
Date: Thu, 07 Sep 2017 01:35:48 +0000
Message-ID: <29059.rc137429722@nixpkgs.nixlore.dev>
In-Reply-To: <29059.patch.36cf99b6a8bb@nixpkgs.nixlore.dev>
References: <29059@nixpkgs.nixlore.dev> <29059.patch.36cf99b6a8bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29059#discussion_r137429722
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scitools/default.nix b/pkgs/development/python-modules/scitools/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    url = "https://github.com/hplgit/scitools/archive/scitools-${version}.tar.gz";
> +    sha256 = "1aj3i56aim542krynza46plxbci7dfhq9rq7hwfw4946rjbm3klc";
> +  };
> +
> +  buildInputs = [ matplotlib ];
> +  propagatedBuildInputs = [ numpy ];
> +
> +  meta = {

Add the license under meta here with `license = stdenv.lib.licenses.bsd3;`. And also add yourself as maintainer, `maintainers = with stdenv.lib.maintainers; [ jamtrott ];` after adding yourself to https://github.com/NixOS/nixpkgs/blob/master/lib/maintainers.nix.
