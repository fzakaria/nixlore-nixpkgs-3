From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: drop perl dependency
Date: Tue, 03 Dec 2019 12:13:09 +0000
Message-ID: <74789.rc353143011@nixpkgs.nixlore.dev>
In-Reply-To: <74789.patch.2ccb9f5cb5ae@nixpkgs.nixlore.dev>
References: <74789@nixpkgs.nixlore.dev> <74789.patch.2ccb9f5cb5ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74789#discussion_r353143011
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

`nix run` should be avoided, it's experimental and won't work in Nix 2.4 unless you pass `--experimental-features nix-command`.
