From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.svgwrite: 1.3.1 -> 1.4
Date: Wed, 27 May 2020 11:06:43 +0000
Message-ID: <89009.rc431036130@nixpkgs.nixlore.dev>
In-Reply-To: <89009.patch.c9e0014c2174@nixpkgs.nixlore.dev>
References: <89009@nixpkgs.nixlore.dev> <89009.patch.c9e0014c2174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89009#discussion_r431036130
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/svgwrite/default.nix b/pkgs/development/python-modules/svgwrite/default.nix
> @@ -1,21 +1,26 @@
> [...]
>    };
>  
> +  # svgwrite requires Python 3.6 or newer
> +  disabled = !isPy3k || pythonOlder "3.6";
> +
>    propagatedBuildInputs = [
>      pyparsing
>    ];

`pyparsing` is no longer necessary
```suggestion
```
