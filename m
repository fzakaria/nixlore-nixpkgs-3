From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: only refresh hashes in nix-update update step
Date: Tue, 15 Dec 2026 15:27:44 +0000
Message-ID: <601543.rc4931926929@nixpkgs.nixlore.dev>
In-Reply-To: <601543.patch.97fbbcbbae60@nixpkgs.nixlore.dev>
References: <601543@nixpkgs.nixlore.dev> <601543.patch.97fbbcbbae60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601543#discussion_r4931926929
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215152744.TYqdNd9AZyTKyvZHB2XYnCo2E9VNTaRjP9B4L6B0ffA@z>

> diff --git a/pkgs/by-name/co/codex/update-build-commit.sh b/pkgs/by-name/co/codex/update-build-commit.sh
> @@ -9,10 +9,18 @@ package_file="$package_dir/package.nix"
> [...]
> +  echo "Unexpected Codex release tag: $tag" >&2
> +  exit 1
> +fi
>  commit=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location \
>    "https://api.github.com/repos/openai/codex/commits/$tag" \
>    | jq --exit-status --raw-output '.sha')
> 
> +sed --in-place --regexp-extended \

`update-source-version` exists in `common-updater-scripts`
