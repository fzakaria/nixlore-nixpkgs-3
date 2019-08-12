From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stm32loader: init at 0.5.0
Date: Mon, 12 Aug 2019 01:42:34 +0000
Message-ID: <66497.rc312766049@nixpkgs.nixlore.dev>
In-Reply-To: <66497.patch.42e55dbe9a5b@nixpkgs.nixlore.dev>
References: <66497@nixpkgs.nixlore.dev> <66497.patch.42e55dbe9a5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66497#discussion_r312766049
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stm32loader/default.nix b/pkgs/development/python-modules/stm32loader/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1w6jg4dcyz6si6dcyx727sxi75wnl0j89xkiwqmsw286s1y8ijjw";
> +  };
> +
> +  propagatedBuildInputs = [ progress pyserial ];
> +
> +  checkInputs = [ pytest ];

I noticed test would fail on python 2.7 with
` ImportError: No module named mock`

```suggestion
  checkInputs = [ pytest ] ++ lib.optional isPy27 mock;
```

> https://github.com/florisla/stm32loader/blob/master/tests/unit/test_bootloader.py#L12
