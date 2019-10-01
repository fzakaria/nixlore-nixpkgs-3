From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 12.1.6 -> 12.3.5, bundler: 1.17.2 -> 1.17.3
Date: Tue, 01 Oct 2019 23:14:55 +0000
Message-ID: <70216.rc330315826@nixpkgs.nixlore.dev>
In-Reply-To: <70216.patch.c115d4df8857@nixpkgs.nixlore.dev>
References: <70216@nixpkgs.nixlore.dev> <70216.patch.c115d4df8857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70216#discussion_r330315826
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix b/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
> @@ -1,21 +1,27 @@
> [...]
> +  goPackagePath = "gitlab.com/gitlab-org/gitlab-workhorse";
> +  goDeps = ./deps.nix;
> +  buildInputs = [ git ];
>  
>    makeFlags = [ "PREFIX=$(out)" "VERSION=${version}" "GOCACHE=$(TMPDIR)/go-cache" ];
>  
> +  postConfigure = ''
> +    rm -r "$NIX_BUILD_TOP/go/src/gitlab.com/gitlab-org/labkit/vendor"

This also needs a comment.
