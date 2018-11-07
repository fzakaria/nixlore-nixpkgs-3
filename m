From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Wed, 07 Nov 2018 13:07:46 +0000
Message-ID: <49676.rc231496332@nixpkgs.nixlore.dev>
In-Reply-To: <49676.patch.54609c7f20e2@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev> <49676.patch.54609c7f20e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#discussion_r231496332
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gin-config/default.nix b/pkgs/development/python-modules/gin-config/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1zqzhg8nqdqjx0sjrsrs9bpyiaqqlyihqhhy2ijrpp62x9rjllga";
> +
> +  };
> +
> +  buildInputs = [ six enum34 tensorflow ];

I'd add an optional parameter `withTensorflow ? false` here as it seems to be optional according to `setup.py`: https://github.com/google/gin-config/blob/master/setup.py#L51

This might look like this then:

``` nix
{
  # ...
  propagatedBuildInputs = [ six enum34 ] ++ lib.optional withTensorflow tensorflow;
}
```

From my understanding this project doesn't need to be used for ML projects and in such a case I doubt that you want to have `tensorflow` in your build closure :)
