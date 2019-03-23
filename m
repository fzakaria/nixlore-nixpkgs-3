From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.zeep: Enable test suite for Python 3
Date: Sat, 23 Mar 2019 02:01:55 +0000
Message-ID: <58154.rc268377822@nixpkgs.nixlore.dev>
In-Reply-To: <58154.patch.a162d40806b1@nixpkgs.nixlore.dev>
References: <58154@nixpkgs.nixlore.dev> <58154.patch.a162d40806b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58154#discussion_r268377822
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioresponses/default.nix b/pkgs/development/python-modules/aioresponses/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  # Skip a test which makes requests to httpbin.org
> +  checkPhase = ''
> +    ${python.interpreter} -m pytest -k "not test_address_as_instance_of_url_combined_with_pass_through"
> +  '';
> +
> +  meta = {
> +    description = "Aioresponses is a helper to mock/fake web requests in python aiohttp package.";

```suggestion
    description = "A helper to mock/fake web requests in python aiohttp package";
```

> https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes `description`
