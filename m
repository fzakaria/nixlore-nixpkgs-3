From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonvpn-cli-ng: init at 2.2.0
Date: Thu, 16 Jan 2020 22:59:49 +0000
Message-ID: <77407.rc367693587@nixpkgs.nixlore.dev>
In-Reply-To: <77407.patch.b45c4d2d88c9@nixpkgs.nixlore.dev>
References: <77407@nixpkgs.nixlore.dev> <77407.patch.b45c4d2d88c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77407#discussion_r367693587
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-cli-ng/default.nix b/pkgs/applications/networking/protonvpn-cli-ng/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "protonvpn-cli-ng";
> +    rev = "v${version}";
> +    sha256 = "11fvnnr5p3qdc4y10815jnydcjvxlxwkkq9kvaajg0yszq84rwkz";
> +  };
> +
> +  propagatedBuildInputs =
> +    (with python3Packages; [ requests docopt setuptools pythondialog ])
> +    ++ [ dialog openvpn ];

style nit

```
propagatedBuildInputs = (with python3Packages; [ 
  requests 
  docopt 
  setuptools 
  pythondialog 
]) ++ [ 
  dialog 
  openvpn 
];
```
