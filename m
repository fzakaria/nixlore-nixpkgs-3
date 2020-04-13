From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypandoc: unstable-2018-06-18 -> 1.5
Date: Mon, 13 Apr 2020 12:10:49 +0000
Message-ID: <85131.rc407448990@nixpkgs.nixlore.dev>
In-Reply-To: <85131.patch.9d03736a4cee@nixpkgs.nixlore.dev>
References: <85131@nixpkgs.nixlore.dev> <85131.patch.9d03736a4cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85131#discussion_r407448990
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypandoc/default.nix b/pkgs/development/python-modules/pypandoc/default.nix
> @@ -3,21 +3,21 @@
> [...]
> +    sha256 = "1lpslfns6zxx7b0xr13bzg921lwrj5am8za0b2dviywk6iiib0ld";
>    };
>  
>    postPatch = ''
>      # set pandoc path statically
>      sed -i '/^__pandoc_path = None$/c__pandoc_path = "${pandoc}/bin/pandoc"' pypandoc/__init__.py
>  
>      # Fix tests: requires network access

```suggestion
    # Skip test that requires network access
```
