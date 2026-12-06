From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Sun, 06 Dec 2026 21:45:39 +0000
Message-ID: <598263.rc4819017068@nixpkgs.nixlore.dev>
In-Reply-To: <598263.patch.aef45fe0a19a@nixpkgs.nixlore.dev>
References: <598263@nixpkgs.nixlore.dev> <598263.patch.aef45fe0a19a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598263#discussion_r4819017068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206214539.JaWmppFv2lncjw7yvRz7LN71vHWUiOFVG6w9sgqhs28@z>

> diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
> @@ -2,137 +2,277 @@
> [...]
> +      hash = "sha256-NluGnAYCvRUWDoD7NUIxuLjK11rHEydUh00DSYSAFzY=";
> +    };
> +
> +    # Upstream applies this with `git apply --ignore-whitespace`; keep the
> +    # same leniency since some hunks were authored against a worktree.
> +    postPatch = ''
> +      patch -p1 --batch --ignore-whitespace < ${./libfido2-token2.patch}
> +    '';

if this is an upstream patch, why do we vendor it then?
