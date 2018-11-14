From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astroquery: init at 0.3.8
Date: Wed, 14 Nov 2018 21:30:44 +0000
Message-ID: <50360.rc233627148@nixpkgs.nixlore.dev>
In-Reply-To: <50360.patch.442d805bd1ba@nixpkgs.nixlore.dev>
References: <50360@nixpkgs.nixlore.dev> <50360.patch.442d805bd1ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50360#discussion_r233627148
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astroquery/default.nix b/pkgs/development/python-modules/astroquery/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ astropy requests keyring beautifulsoup4 html5lib ];
> +
> +  meta = with pkgs.lib; {
> +    description = "Functions and classes to access online data resources";
> +    homepage = "https://astroquery.readthedocs.io/";
> +    license = licenses.bsdOriginal;

```suggestion
    license = licenses.bsd3;
```
according to https://astroquery.readthedocs.io/en/latest/license.html
