From: "lebastr" <lebastr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tifffile: init at v0.13.0
Date: Thu, 11 Jan 2018 19:40:33 +0000
Message-ID: <33750.rc161055803@nixpkgs.nixlore.dev>
In-Reply-To: <33750.rc161003944@nixpkgs.nixlore.dev>
References: <33750@nixpkgs.nixlore.dev> <33750.rc161003944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33750#discussion_r161055803
X-GitHub-Login: lebastr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tifffile/default.nix b/pkgs/development/python-modules/tifffile/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "tifffile";
> +    inherit rev;
> +    sha256 = "0adm1zf3b4gf8yjriidjnl9abcycqiy5bzannwyb8rcbh3jwdbzv";
> +  };
> +
> +  buildInputs = [ nose ];
> +    
> +  propagatedBuildInputs = [ numpy ] ++ lib.optional isPy27 futures ++ lib.optional (pythonOlder "3.0") enum34;

This expression is equal this piece of code in [setup.py](https://github.com/blink1073/tifffile/blob/f8c0f4d6addbee2a90060f87fb19458b7b06a286/setup.py):
```python
        'enum34;python_version<"3.0"',
        'futures; python_version == "2.7"'
```
