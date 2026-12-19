From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaraco-path: unbreak on darwin, avoid rebuilds on non-darwin platforms
Date: Sat, 19 Dec 2026 19:44:41 +0000
Message-ID: <604032.rc4989630039@nixpkgs.nixlore.dev>
In-Reply-To: <604032.patch.b20f8bfbe754@nixpkgs.nixlore.dev>
References: <604032@nixpkgs.nixlore.dev> <604032.patch.b20f8bfbe754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604032#discussion_r4989630039
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219194441.U3-ovJs3gz9J5QEeoQbTmagR1hmCOthCz1XthxP8-44@z>

> diff --git a/pkgs/development/python-modules/jaraco-path/default.nix b/pkgs/development/python-modules/jaraco-path/default.nix
> @@ -3,34 +3,53 @@
> [...]
> +      license = lib.licenses.mit;
> +      maintainers = with lib.maintainers; [ dotlambda ];
> +    };
> +  }
> +  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +    dependencies = [
> +      pyobjc-framework-Cocoa
> +    ];

```suggestion
  dependencies = lib.optionals stdenv.hostPlatform.isDarwin [
    pyobjc-framework-Cocoa
  ];
```
does not cause any rebuilds
