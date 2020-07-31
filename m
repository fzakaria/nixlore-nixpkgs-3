From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-fhs-userenv: change to using bubblewrap over chrootenv
Date: Fri, 31 Jul 2020 09:31:36 +0000
Message-ID: <55973.rc463507117@nixpkgs.nixlore.dev>
In-Reply-To: <55973.patch.6221036f13d4@nixpkgs.nixlore.dev>
References: <55973@nixpkgs.nixlore.dev> <55973.patch.6221036f13d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55973#discussion_r463507117
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/default.nix b/pkgs/build-support/build-fhs-userenv/default.nix
> @@ -1,35 +1,113 @@
> [...]
> +    exec ${bubblewrap}/bin/bwrap \
> +      --dev-bind /dev /dev \
> +      --proc /proc \
> +      --chdir "$(pwd)" \
> +      --unshare-all \
> +      --share-net \
> +      --die-with-parent \
> +      --ro-bind /nix /nix \

Would this break single user nix?
