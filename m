From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Wed, 04 Sep 2019 01:25:03 +0000
Message-ID: <68014.rc320539339@nixpkgs.nixlore.dev>
In-Reply-To: <68014.r283336181@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev> <68014.r283336181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#discussion_r320539339
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mkldnn/default.nix b/pkgs/development/libraries/mkldnn/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    inherit bash;
> +  }) ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  doCheck = true;
> +
> +  checkInputs = [ autoPatchelfHook ];

I would still add a comment stating why this is necessary
```suggestion
  # the test executables aren't able to find libmkldnn.so through LD_LIBRARY_PATH, so patch them.
  checkInputs = [ autoPatchelfHook ];
```
