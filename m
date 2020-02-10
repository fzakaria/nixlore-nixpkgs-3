From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `types.secretPath`
Date: Mon, 10 Feb 2020 14:38:29 +0000
Message-ID: <78640.rc377100930@nixpkgs.nixlore.dev>
In-Reply-To: <78640.patch.eba84e329ba3@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev> <78640.patch.eba84e329ba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640#discussion_r377100930
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/secrets.nix b/lib/secrets.nix
> @@ -0,0 +1,75 @@
> [...]
> +          # Both above cases can be handled by just passing along the path
> +          # directly
> +          path
> +        # The path is neither a /nix/store path nor is it a literal path,
> +        # meaning there's no way to put this path into the store
> +        else throw ("secretInNixStore: The path '${toString path}' can't be in "
> +          + "the Nix store. You probably don't need to use secretInNixStore for "
> +          + "this path.");

Same
