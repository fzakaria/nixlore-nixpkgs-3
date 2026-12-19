From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaraco-path: unbreak on darwin, avoid rebuilds on non-darwin platforms
Date: Sat, 19 Dec 2026 19:50:36 +0000
Message-ID: <604032.rc4989651165@nixpkgs.nixlore.dev>
In-Reply-To: <604032.patch.b20f8bfbe754@nixpkgs.nixlore.dev>
References: <604032@nixpkgs.nixlore.dev> <604032.patch.b20f8bfbe754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604032#discussion_r4989651165
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219195036.7HSeWWYaU3BMH3ZCYzx1Gxb3ntlKt530g-E52jQWBMY@z>

> diff --git a/pkgs/development/python-modules/jaraco-path/default.nix b/pkgs/development/python-modules/jaraco-path/default.nix
> @@ -3,34 +3,53 @@
> [...]
> +      ./darwin-pyobjc-framework-Cocoa.patch
> +    ];
> +
> +    # test_is_hidden_Darwin assumes ~/Library exists and is hidden, which is not
> +    # true in the Nix build sandbox.
> +    disabledTests = [
> +      "test_is_hidden_Darwin"
> +    ];

```suggestion
    disabledTests = if stdenv.hostPlatform.isDarwin then [
      "test_is_hidden_Darwin"
    ] else null;
```
