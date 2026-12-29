From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feynman: init at 0.5.74
Date: Tue, 29 Dec 2026 13:50:02 +0000
Message-ID: <593648.rc5086558442@nixpkgs.nixlore.dev>
In-Reply-To: <593648.patch.261fc497b6f3@nixpkgs.nixlore.dev>
References: <593648@nixpkgs.nixlore.dev> <593648.patch.261fc497b6f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593648#discussion_r5086558442
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feynman/package.nix b/pkgs/by-name/fe/feynman/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Open source AI research agent";
> +    homepage = "https://feynman.is/";
> +    downloadPage = "https://www.npmjs.com/package/@companion-ai/feynman";
> +    changelog = "https://github.com/Companion-Inc/feynman/blob/v${finalAttrs.version}/RELEASES.md";

```suggestion
    changelog = "https://github.com/Companion-Inc/feynman/blob/${finalAttrs.src.rev}/RELEASES.md";
```
