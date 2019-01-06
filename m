From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 3.2.1
Date: Sun, 06 Jan 2019 12:39:03 +0000
Message-ID: <48726.rc245507130@nixpkgs.nixlore.dev>
In-Reply-To: <48726.patch.21b4c804016a@nixpkgs.nixlore.dev>
References: <48726@nixpkgs.nixlore.dev> <48726.patch.21b4c804016a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48726#discussion_r245507130
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/social-auth-core/default.nix b/pkgs/development/python-modules/social-auth-core/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    httpretty
> +    coverage
> +    nose
> +    rednose
> +  ];
> +
> +  # “import xmlsec” in tests requires libxmlsec1-openssl to be available
> +  LD_LIBRARY_PATH = [ "${lib.getLib pkgs.xmlsec}/lib" ];

`makeLibraryPath`
