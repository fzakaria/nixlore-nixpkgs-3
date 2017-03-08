From: "mogria" <mogria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime3: fix hardcoded /bin/bash when executing commands for build systems
Date: Wed, 08 Mar 2017 11:08:13 +0000
Message-ID: <23561.rc104895017@nixpkgs.nixlore.dev>
In-Reply-To: <23561.rc104492421@nixpkgs.nixlore.dev>
References: <23561@nixpkgs.nixlore.dev> <23561.rc104492421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23561#discussion_r104895017
X-GitHub-Login: mogria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime3/default.nix b/pkgs/applications/editors/sublime3/default.nix
> @@ -33,15 +33,15 @@ in let
> [...]
>        mkdir Default.sublime-package-fix
>        ( cd Default.sublime-package-fix
>          ${unzip}/bin/unzip ../Packages/Default.sublime-package > /dev/null
>          substituteInPlace "exec.py" --replace \
> -          '["/bin/bash"' \
> -          '["/usr/bin/env", "bash"'
> +          "[\"/bin/bash\"" \
> +          "[\"$out/sublime_bash\""

So is this fine? As you've said, It's already revised in the second commit.
