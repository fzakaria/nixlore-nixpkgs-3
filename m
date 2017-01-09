From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox, thunderbird: add updateScript
Date: Mon, 09 Jan 2017 14:17:24 +0000
Message-ID: <21405.rc95162217@nixpkgs.nixlore.dev>
In-Reply-To: <21405.patch.138407abd76e@nixpkgs.nixlore.dev>
References: <21405@nixpkgs.nixlore.dev> <21405.patch.138407abd76e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21405#discussion_r95162217
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/update.nix b/pkgs/applications/networking/browsers/firefox/update.nix
> @@ -0,0 +1,54 @@
> [...]
> +    /sha512/
> +  # update the hash
> +    s/".*"/"$shasum"/
> +  # write then quit
> +    wq
> +  COMMANDS
> +
> +  popd

Why are pushd/popd necessary?
