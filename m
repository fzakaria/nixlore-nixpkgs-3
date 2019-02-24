From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Initialize python pyviz stack and intake
Date: Sun, 24 Feb 2019 16:19:36 +0000
Message-ID: <56303.rc259628397@nixpkgs.nixlore.dev>
In-Reply-To: <56303.patch.5785c2c5ba91@nixpkgs.nixlore.dev>
References: <56303@nixpkgs.nixlore.dev> <56303.patch.5785c2c5ba91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56303#discussion_r259628397
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panel/default.nix b/pkgs/development/python-modules/panel/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "21fc6729909dba4ba8c9a84b7fadd293322cc2594d15ac73b0f66a5ceffd1f98";
> +  };
> +
> +  postConfigure = ''
> +   substituteInPlace setup.py \

```suggestion
    substituteInPlace setup.py \
```
