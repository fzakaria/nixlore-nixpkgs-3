From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayward: init at 26.10.0-beta.5
Date: Tue, 29 Dec 2026 14:12:39 +0000
Message-ID: <608924.rc5086799864@nixpkgs.nixlore.dev>
In-Reply-To: <608924.patch.7d83d7a2b729@nixpkgs.nixlore.dev>
References: <608924@nixpkgs.nixlore.dev> <608924.patch.7d83d7a2b729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608924#discussion_r5086799864
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229141239.2pRmdMBL_nKVbqvzxPgHUOgM1lHwY9lsHMaNng30pEs@z>

> diff --git a/pkgs/by-name/sw/swayward/package.nix b/pkgs/by-name/sw/swayward/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +    "--package"
> +    "swayward"
> +    "--package"
> +    "swayward-ipc"
> +  ];
> +
> +  # Test suite requires an EGL display and the network-fetched sway-ipc-oracle cache; runs in upstream CI.
> +  doCheck = false;

Because `doCheck = true;` is the default for rust packages, you should remove this line and add a
```nix
 checkFlags = [
    # reason for disabling test
    "--skip=example::tests:example_test"
  ];
```
for all the checks/tests not working. That's the way to go. disabling all tests on default isn't
