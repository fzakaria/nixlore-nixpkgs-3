From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaywardgreet: init at 26.10.0-beta.2
Date: Tue, 29 Dec 2026 14:41:27 +0000
Message-ID: <608922.rc5087105429@nixpkgs.nixlore.dev>
In-Reply-To: <608922.patch.8c44698ed4a5@nixpkgs.nixlore.dev>
References: <608922@nixpkgs.nixlore.dev> <608922.patch.8c44698ed4a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608922#discussion_r5087105429
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229144127.3fZZuGe702kJOsOtOvOACYCzlzV3avM1ioUk1zB1FG8@z>

> diff --git a/pkgs/by-name/sw/swaywardgreet/package.nix b/pkgs/by-name/sw/swaywardgreet/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    libGL
> +    libxkbcommon
> +    pango
> +    wayland
> +  ];
> +
> +  # Full test suite runs in upstream CI.
> +  doCheck = false;

same mistake as in #608924 Please remove this line and add
```nix
checkFlags = [
    # reason for disabling test
    "--skip=example::tests:example_test"
  ];
```
for all tests not working
