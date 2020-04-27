From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Mon, 27 Apr 2020 07:03:06 +0000
Message-ID: <85930.rc415560992@nixpkgs.nixlore.dev>
In-Reply-To: <85930.patch.5db5f2fc4e5f@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev> <85930.patch.5db5f2fc4e5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#discussion_r415560992
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dotnet-modules/python-language-server/create_deps.sh b/pkgs/development/dotnet-modules/python-language-server/create_deps.sh
> @@ -0,0 +1,36 @@
> +#! /usr/bin/env bash
> +#! nix-shell -i python dotnet-sdk_3

```suggestion
#! /usr/bin/env nix-shell
#! nix-shell -p python3 dotnet-sdk_3 -i bash
```

My suggestion above looks correct, but it was mostly done off the top of my head... I have this link bookmarked, which might help troubleshoot if I'm actually wrong: https://gist.github.com/travisbhartwell/f972aab227306edfcfea. (Note: `-i` is for the interpreter -- this is a bash script, so it should be bash and not python.)

You can test this by running the script as you normally would: `./create_deps.sh path/to/ms/py/lsp/src`. If it works, it's probably right :P
