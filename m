From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mpld3: init at 0.3
Date: Sat, 02 Nov 2019 00:04:10 +0000
Message-ID: <70457.rc341787045@nixpkgs.nixlore.dev>
In-Reply-To: <70457.patch.101d5c1290d8@nixpkgs.nixlore.dev>
References: <70457@nixpkgs.nixlore.dev> <70457.patch.101d5c1290d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70457#discussion_r341787045
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpld3/default.nix b/pkgs/development/python-modules/mpld3/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  propagatedBuildInputs = [ matplotlib jinja2 ];
> +  # Tests disabled as they need a working X display
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "D3 Viewer for Matplotlib";
> +    homepage    = "http://mpld3.github.io";

```suggestion
    homepage    = "http://mpld3.github.io";
    license     = licenses.bsd3;
```
