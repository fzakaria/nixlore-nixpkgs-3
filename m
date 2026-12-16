From: "gegnep" <gegnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimoire-deadlock: 1.35.1 -> 1.36.0
Date: Wed, 16 Dec 2026 22:49:20 +0000
Message-ID: <602324.r6381821629@nixpkgs.nixlore.dev>
In-Reply-To: <602324@nixpkgs.nixlore.dev>
References: <602324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602324#pullrequestreview-6381821629
X-GitHub-Login: gegnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I approved this too early, sorry! `version` is still `1.35.1`, so `src` fetches the v1.35.1 tag and fails against the new hash:

```
error: hash mismatch in fixed-output derivation '/nix/store/5hh0a0a7adl9rna8zyp9l9s92wv0p50a-source.drv':
    specified: sha256-IjZhX7L8A/c8DXUV6/hkMyKzDI+c3yQkORwDY+JI7lA=
          got: sha256-C3BFeU7UsQYsj+LYg+crzvyoQs7X1VR2ETcjy+e7/A0=
```

It just needs:

```nix
version = "1.36.0";
```

with only that changed it builds and launches on `x86_64-linux` and both new hashes are correct.

Two small nits i noticed as well since I finally had the time ;)

- Upstream removed `CHANGELOG.md` in 1.36.0, so `meta.changelog` will 404. The release page works:
  ```nix
  changelog = "https://github.com/Slush97/grimoire/releases/tag/${finalAttrs.src.tag}";
  ```
- `jq` can be dropped from the function arguments and `nativeBuildInputs`, since the `postPatch` check was the only thing using it.
