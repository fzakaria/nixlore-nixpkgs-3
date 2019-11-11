From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geopy: 1.20 -> unstable-2019-11-10
Date: Mon, 11 Nov 2019 18:07:18 +0000
Message-ID: <73158.rc344839103@nixpkgs.nixlore.dev>
In-Reply-To: <73158.patch.6d12f065e912@nixpkgs.nixlore.dev>
References: <73158@nixpkgs.nixlore.dev> <73158.patch.6d12f065e912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73158#discussion_r344839103
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geopy/default.nix b/pkgs/development/python-modules/geopy/default.nix
> @@ -1,31 +1,33 @@
> [...]
> -    inherit pname version;
> -    sha256 = "9419bc90ee6231590c4ae7acf1cf126cefbd0736942da7a6a1436946e80830e2";
> -  };
> +    disabled = !isPy3k; # only Python 3
> +    doCheck = false; # too many checks
>  
> -  doCheck = false;  # too much
> +    buildInputs = [ mock tox pylint ];

```suggestion
```

They're only needed for the tests and since we don't run them ...
Please also remove in the derivation arguments and the other version.
