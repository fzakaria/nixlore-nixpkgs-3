From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-surgeon: init at 0.1.17
Date: Sat, 13 Jun 2026 12:40:25 +0000
Message-ID: <528046.rc3407964926@nixpkgs.nixlore.dev>
In-Reply-To: <528046.patch.776b2ec5240e@nixpkgs.nixlore.dev>
References: <528046@nixpkgs.nixlore.dev> <528046.patch.776b2ec5240e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528046#discussion_r3407964926
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613124025.5j1NDxIRDtb8LsfQ9d7zYm56EZf8u_pRnwJwILS8CIk@z>

> diff --git a/pkgs/by-name/gi/git-surgeon/package.nix b/pkgs/by-name/gi/git-surgeon/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-PbhASsdDxmVcIzV+oHIbpX70zjSeNvkwGcbhQRi88rE=";
> +
> +  nativeCheckInputs = [
> +    git
> +    python3Packages.pytest
> +    python3Packages.pytest-xdist

Shouldn't this be `python3.withPackages (p: [ p.pytest p.pytest-xdist ])`?
