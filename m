From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brotab: init at 0.0.5
Date: Thu, 09 Jan 2020 00:30:24 +0000
Message-ID: <73777.rc364510344@nixpkgs.nixlore.dev>
In-Reply-To: <73777.patch.d9935b1f717a@nixpkgs.nixlore.dev>
References: <73777@nixpkgs.nixlore.dev> <73777.patch.d9935b1f717a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73777#discussion_r364510344
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/brotab/default.nix b/pkgs/tools/misc/brotab/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  propagatedBuildInputs = with python.pkgs; [
> +    requests
> +    flask
> +    requests
> +    pytest
> +    psutil
> +  ];
> +

I would still like tests, this is what I came up with for the unit tests:

```suggestion

  # test_integration.py requires Chrome browser session
  checkPhase = ''
    ${python.interpreter} -m unittest brotab/tests/test_{brotab,utils}.py
  '';
  
```
