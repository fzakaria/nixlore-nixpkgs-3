From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytrends: init at 4.6.0
Date: Mon, 05 Aug 2019 17:38:59 +0000
Message-ID: <66069.rc310715319@nixpkgs.nixlore.dev>
In-Reply-To: <66069.patch.fd4545f35bcb@nixpkgs.nixlore.dev>
References: <66069@nixpkgs.nixlore.dev> <66069.patch.fd4545f35bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66069#discussion_r310715319
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytrends/default.nix b/pkgs/development/python-modules/pytrends/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  propagatedBuildInputs = [ requests lxml pandas ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Pseudo API for Google Trends";
> +    homepage = "https://github.com/GeneralMills/pytrends";
> +    license = licenses.asl20;
> +    maintainers = maintainers.mmahut;

```suggestion
    maintainers = [ maintainers.mmahut ];
```
