From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: pint: init at 0.7.2
Date: Sun, 13 Nov 2016 21:21:01 +0000
Message-ID: <20370.rc87721957@nixpkgs.nixlore.dev>
In-Reply-To: <20370.rc87719971@nixpkgs.nixlore.dev>
References: <20370@nixpkgs.nixlore.dev> <20370.rc87719971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20370#discussion_r87721957
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14909,6 +14909,22 @@ in {
> [...]
> +    version = "0.7.2";
> +
> +    meta = {
> +      description = "Physical quantities module";
> +      license = licenses.bsd3;
> +    };
> +
> +    src = pkgs.fetchFromGitHub {

Having packages closer to the source makes indeed more sense and is something which I think we eventually should strive for. Sometimes we do use GitHub packages when the distributed archives don't include tests. 

There isn't any written policy and so what I write here is my own opinion on the matter.
What I think is most important is that we use the exact same source as is used when doing a `pip install`. Aside from that, I would like to keep the expressions as uniform as possible, because it makes it easier to maintain as well as to make larger changes, like (future) methods to automate some of the packaging.
