From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Sat, 14 Oct 2017 05:24:06 +0000
Message-ID: <30399.rc144686773@nixpkgs.nixlore.dev>
In-Reply-To: <30399.patch.3a53c2fd1e5a@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev> <30399.patch.3a53c2fd1e5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#discussion_r144686773
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/bootstrap.xml b/doc/bootstrap.xml
> @@ -0,0 +1,128 @@
> [...]
> +
> +    inherit system;
> +
> +    inherit (builtin-paths) tar gzip coreutils;
> +    tarball = stage1-tarball;
> +  };
> +
> +  stage1 = import stage1-path { inherit system; };

We should probably set `config = {};` in the nixpkgs arguments here, to prevent nondeterminism caused by `~/.config/nixpkgs/config.nix`.
