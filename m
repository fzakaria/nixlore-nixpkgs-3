From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-desktop: init at 26.12.3
Date: Tue, 20 Oct 2026 20:07:57 +0000
Message-ID: <573087.c6300371410@nixpkgs.nixlore.dev>
In-Reply-To: <573087@nixpkgs.nixlore.dev>
References: <573087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573087#issuecomment-6300371410
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261020200757.cHvUaua_Fi9nVXeh7RSpHjjL6QGp64yRXIG7hl0Bbls@z>

A few suggestions:

- Sable v2.0.3 already got released two days ago
- It would be better to first rewrite the sable-unwrapped package for Sable v2, as we can reuse the built frontend/wasm for this package directly, just like cinny-desktop does ([example for sable](https://git.bartoostveen.nl/bart/nix-packages/src/commit/0adef6c069cc9e85cde95309003b82b5903d06c2/pkgs/sable-next-desktop/package.nix#L56-L64)), as well as inherit the cargo vendor directory directly, so that `nixpkgs-update` can, theoretically, update this package automatically (including the deepfilternet model), unless e.g. the wasm bindgen CLI version changes (more opportunity for automation to do it itself is more better)
- I propose, in order to not deviate from the upstream build process to much (and we don't want to manually keep too many hashes in sync), we should download the deepfilternet assets using the upstream script in a fixed-output derivation, [like so](https://git.bartoostveen.nl/bart/nix-packages/src/commit/0adef6c069cc9e85cde95309003b82b5903d06c2/pkgs/sable-next-unwrapped/deepfilternet.nix)
- In spirit of the above, we should just call `pnpm build` for the frontend, no need to call whatever it does ourselves.
- I propose we pull the source from git.sable.moe instead, as that is now their official release channel. This way, we can omit the custom update script, as `nix-update` can recognize the Forgejo/Gitea fetcher, fetch the Sable releases from there, and find the latest tag
- I propose we make including deepfilternet models optional, as Sable functions perfectly fine if you set `SABLE_SKIP_DEEPFILTERNET` during the frontend build

If you want a reference, I already wrote packages a few days back that are close to upstreamable, do note they are webkit builds instead of CEF.

- https://git.bartoostveen.nl/bart/nix-packages/src/commit/0adef6c069cc9e85cde95309003b82b5903d06c2/pkgs/sable-next-unwrapped/package.nix
- https://git.bartoostveen.nl/bart/nix-packages/src/commit/0adef6c069cc9e85cde95309003b82b5903d06c2/pkgs/sable-next-unwrapped/deepfilternet.nix
- https://git.bartoostveen.nl/bart/nix-packages/src/commit/0adef6c069cc9e85cde95309003b82b5903d06c2/pkgs/sable-next-desktop/package.nix

Thanks!
