From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] inTreeCargoUpdater: init, use for Rust packages with in-tree source
Date: Sun, 27 Dec 2026 10:28:49 +0000
Message-ID: <607971.rc5065771544@nixpkgs.nixlore.dev>
In-Reply-To: <607971.patch.e0010a711ab2@nixpkgs.nixlore.dev>
References: <607971@nixpkgs.nixlore.dev> <607971.patch.e0010a711ab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607971#discussion_r5065771544
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227102849.YWZRQMY5ay17PU4BbTyqaTje2QLLMyyqs8lHaIj7oUE@z>

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -1128,6 +1128,22 @@ Similar to `gitUpdater`, but updates the `rev` and `version` attribute per [Nixp
> 
> +#### `inTreeCargoUpdater`
> +
> +Used for Rust packages whose source lives in Nixpkgs.

We may want to hook something like this up for out-of-tree packages that we vendor Cargo.lock for. I've been working on making sure we run `nix-update --generate-lockfile`, but that does still mean the lockfile only updates when the upstream package does (maybe we should be using Debian-style revisions for those `x.y.z-N`)
