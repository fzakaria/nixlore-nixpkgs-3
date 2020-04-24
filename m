From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/unit: update service configuration and update unit to 1.17
Date: Fri, 24 Apr 2020 05:12:54 +0000
Message-ID: <85225.rc414298133@nixpkgs.nixlore.dev>
In-Reply-To: <85225@nixpkgs.nixlore.dev>
References: <85225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85225#discussion_r414298133
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/php/unit.nix b/nixos/tests/php/unit.nix
> @@ -0,0 +1,101 @@
> +import ../make-test-python.nix ({pkgs, ...}:
> + let
> +    testdir = pkgs.writeTextDir "www/info.php" ''
> +      <?php
> +        phpinfo();
> +      ?>
> +    '';

Can be compressed to a single line, closing tags aren't needed and is even discouraged to use according to commonly used code styles.
```suggestion
    testdir = pkgs.writeTextDir "www/info.php" "<?php phpinfo();";
```
