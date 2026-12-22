From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tangled-knot, tangled-bobbin, tangled-spindle: init at 1.20.2
Date: Tue, 22 Dec 2026 14:14:16 +0000
Message-ID: <605737.rc5018472726@nixpkgs.nixlore.dev>
In-Reply-To: <605737.patch.9d4d2cb93098@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.patch.9d4d2cb93098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5018472726
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222141416.U2_U7r6J_1z7HzKxvnCzhYgsU9I8Ds7R-Bl-og4MQAU@z>

> diff --git a/pkgs/by-name/ta/tangled-spindle/package.nix b/pkgs/by-name/ta/tangled-spindle/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  nativeCheckInputs = [ gitMinimal ];
> +
> +  passthru = {
> +    inherit hydrant-ffi;
> +    tests.nixos = nixosTests.tangled-spindle;
> +    updateScript = nix-update-script {
> +      extraArgs = [ "--version-regex=v(\\d+\\.\\d+\\.\\d+)$" ];

```suggestion
      extraArgs = [
         "--version-regex"
         "v(\\d+\\.\\d+\\.\\d+)$"
      ];
```
