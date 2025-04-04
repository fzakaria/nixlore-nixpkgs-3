From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcp: init at 0.9.2
Date: Fri, 04 Apr 2025 20:19:00 +0000
Message-ID: <361923.rc2029389749@nixpkgs.nixlore.dev>
In-Reply-To: <361923.patch.1cc0193e74a4@nixpkgs.nixlore.dev>
References: <361923@nixpkgs.nixlore.dev> <361923.patch.1cc0193e74a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361923#discussion_r2029389749
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250404201900.Oy-S0wHyAqGPvL4kQvk71wXVLV9ZrcQNd4SLBBSDDeg@z>

> diff --git a/pkgs/by-name/qc/qcp/package.nix b/pkgs/by-name/qc/qcp/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Experimental high-performance remote file copy utility for long-distance internet connections";
> +    homepage = "https://github.com/crazyscot/qcp";
> +    changelog = "https://github.com/crazyscot/qcp/releases/tag/v{finalAttrs.version}";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ poptart ];

```suggestion
    maintainers = with lib.maintainers; [ poptart ];
    platforms = lib.platforms.linux;
```
