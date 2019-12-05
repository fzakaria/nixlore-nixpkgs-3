From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: drop perl dependency
Date: Thu, 05 Dec 2019 18:45:08 +0000
Message-ID: <74789.rc354483860@nixpkgs.nixlore.dev>
In-Reply-To: <74789.rc353143011@nixpkgs.nixlore.dev>
References: <74789@nixpkgs.nixlore.dev> <74789.rc353143011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74789#discussion_r354483860
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/src/command-not-found.cpp b/nixos/modules/programs/command-not-found/src/command-not-found.cpp
> @@ -0,0 +1,141 @@
> [...]
> +      if (status == 0 && waitpid(pid, &status, 0) != -1) {
> +        if (WIFEXITED(status) && WEXITSTATUS(status) == 0) {
> +          return 126;
> +        }
> +      }
> +    } else if (getenv("NIX_AUTO_RUN")) {
> +      std::string attrname = std::string("nixpkgs.") + package;
> +      std::vector<const char *> args = {"nix", "run", &attrname[0],

Yeah, we should replace those by `nix-build` etc. (or add `--experimental-features nix-command` to those invocations, but that's tricky because it could override the user's experimental-features setting).
