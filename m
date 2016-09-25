From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.jsbeautifier: init at 1.6.4.0
Date: Sun, 25 Sep 2016 20:49:47 +0000
Message-ID: <18958.rc80391706@nixpkgs.nixlore.dev>
In-Reply-To: <18958.patch.6aff7362c97d@nixpkgs.nixlore.dev>
References: <18958@nixpkgs.nixlore.dev> <18958.patch.6aff7362c97d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18958#discussion_r80391706
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7317,6 +7332,23 @@ in modules // {
>      };
>    };
>  
> +  jsbeautifier = buildPythonApplication rec {
> +    name = "jsbeautifier-1.6.4";
> +
> +    buildInputs = with self; [ editorconfig pytest six ];

Are you sure it needs six only during building, and not during run-time?
Also, did you check whether the tests are actually run with all interpreter versions?
