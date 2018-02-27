From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPackages should not know about the top-level targetPlatform
Date: Tue, 27 Feb 2018 16:17:43 +0000
Message-ID: <35543.c368934174@nixpkgs.nixlore.dev>
In-Reply-To: <35543@nixpkgs.nixlore.dev>
References: <35543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35543#issuecomment-368934174
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 1:

1. Make `mkDerivation` a wrapper that desugars the legacy input names as proposed above.

2. Move away from autoconf terminology (isomorphic renaming).

3. Make env hooks more coarse-grained, I see no use for the second axis for them.

4. Revert https://github.com/NixOS/nixpkgs/commit/469fd8983276d851c19827cd9e78a89dd53a5914#diff-7a1764865f30c6cb4c22c2654ebe9a38, ripping off the bandaid that makes packages with miscategorized dependencies work for native.

5. By default only allow references (immediate, not filtering to `depsHost*` and `depsTarget*`. I.e. `nativeBuildInputs` and friends will *not* be allowed to be referenced, unless those derivations are also listed as those other types of deps. This might require Nix modifications for per-output whitelists to accommodate `dev` outputs. (@vcunat clued me into that problem.)
