From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chrootenv: resolve #32802, #32876, #32877, #32878
Date: Wed, 20 Dec 2017 23:02:57 +0000
Message-ID: <32899.rc158158976@nixpkgs.nixlore.dev>
In-Reply-To: <32899.patch.08156be32705@nixpkgs.nixlore.dev>
References: <32899@nixpkgs.nixlore.dev> <32899.patch.08156be32705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32899#discussion_r158158976
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv.c
> @@ -20,56 +21,112 @@
> [...]
> +      if (!strncmp(*envp, env_blacklist[i], strlen(env_blacklist[i]))) {
> +        blacklisted = true;
> +        break;
> +      }
> +    }
> +
> +    if (!blacklisted) {
> +      filtered_envp = realloc(filtered_envp, (n + 2) * sizeof(*envp));

Leaks old memory location of `filtered_envp` in the error case -> this would require a temporary variable that is only copied to `filtered_envp` in the success case
