From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tagstudio: init at 9.6.4
Date: Mon, 21 Dec 2026 01:24:26 +0000
Message-ID: <599571.rc4996089981@nixpkgs.nixlore.dev>
In-Reply-To: <599571.patch.2130cd568afd@nixpkgs.nixlore.dev>
References: <599571@nixpkgs.nixlore.dev> <599571.patch.2130cd568afd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599571#discussion_r4996089981
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221012426.ZvgjZNFXbyAl1Jv63mQVy0QioM4f9KYmYaBQkhZH6R0@z>

> diff --git a/pkgs/by-name/ta/tagstudio/package.nix b/pkgs/by-name/ta/tagstudio/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +    wrapGAppsHook3
> +  ];
> +
> +  buildInputs = [
> +    qt6.qtbase
> +    qt6.qtmultimedia
> +    qt6.qtwayland
> +  ];

```suggestion
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [ qt6.qtwayland ];
```
