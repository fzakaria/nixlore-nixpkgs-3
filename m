From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itstool: fix double-shebang issue on macOS
Date: Mon, 16 Dec 2019 17:18:14 +0000
Message-ID: <74942.rc358360628@nixpkgs.nixlore.dev>
In-Reply-To: <74942.patch.02a5f3e88d1b@nixpkgs.nixlore.dev>
References: <74942@nixpkgs.nixlore.dev> <74942.patch.02a5f3e88d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74942#discussion_r358360628
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/itstool/default.nix b/pkgs/development/tools/misc/itstool/default.nix
> @@ -10,6 +10,22 @@ stdenv.mkDerivation rec {
> [...]
> +  # macOS won't allow the target of a shebang to be an interpreted script,
> +  # causing bin/itstool to get interpreted as bash.
> +  #
> +  # By prefixing /usr/bin/env to the shebang, we have env fork/exec the python
> +  # wrapper, which is perfectly happy to execute an interpreted script.
> +  #
> +  # However, we don't want to do this on Linux, which only allows one argument
> +  # in a shebang.

This sounds like something we can update in patch-shebangs.sh. I didn't realize that /usr/bin/env worked differently! For instance, skipping it here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/patch-shebangs.sh#L64
