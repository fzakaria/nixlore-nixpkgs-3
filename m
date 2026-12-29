From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaywardlock: init at 26.12.0
Date: Tue, 29 Dec 2026 14:38:31 +0000
Message-ID: <608923.rc5087069991@nixpkgs.nixlore.dev>
In-Reply-To: <608923.patch.8d746a232bbe@nixpkgs.nixlore.dev>
References: <608923@nixpkgs.nixlore.dev> <608923.patch.8d746a232bbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608923#discussion_r5087069991
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229143831.Hll_ROO-yF3XgkdFiGI-LkmYnW6VjasaFfodcAAqXKk@z>

> diff --git a/pkgs/by-name/sw/swaywardlock/package.nix b/pkgs/by-name/sw/swaywardlock/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  ];
> +
> +  # Keep the package on real PAM, never the test-auth feature.
> +  buildNoDefaultFeatures = true;
> +  buildFeatures = [ ];
> +
> +  # Full test suite runs in upstream CI.
> +  doCheck = false;

same as in #608924 . Please remove this line and add:
```nix
checkFlags = [
    # reason for disabling test
    "--skip=example::tests:example_test"
  ];
```
for all tests not working
