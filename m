From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wootility: add darwin support; wootility: 5.4.2 -> 5.4.3; wootility: add debtquity as maintainer
Date: Tue, 08 Dec 2026 08:58:03 +0000
Message-ID: <593907.rc4838225735@nixpkgs.nixlore.dev>
In-Reply-To: <593907.patch.1399ecc0260a@nixpkgs.nixlore.dev>
References: <593907@nixpkgs.nixlore.dev> <593907.patch.1399ecc0260a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593907#discussion_r4838225735
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208085803.pM4d6IvAfMWdznNxlkpz7t9ElWyR6vsnLM9rlPXfoqI@z>

> diff --git a/pkgs/by-name/wo/wootility/update.sh b/pkgs/by-name/wo/wootility/update.sh
> @@ -1,15 +1,23 @@
> [...]
> +fi
> +
> +darwin_hash=$(yq --raw-output 'first(.files[] | select(.url | test("arm64\\.dmg$"))) | .sha512' <(echo "$darwin"))
> +linux_hash=$(yq --raw-output 'first(.files[] | select(.url | test("\\.AppImage$"))) | .sha512' <(echo "$linux"))
> +
> +update-source-version wootility "$latest" || true
> +
> +update-source-version wootility "$latest" "sha512-${darwin_hash}" --system=aarch64-darwin --ignore-same-version

This should also work, no?
```suggestion
update-source-version wootility "$latest" "sha512-${darwin_hash}" --system=aarch64-darwin
```
