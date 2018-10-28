From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Sun, 28 Oct 2018 21:49:40 +0000
Message-ID: <49228.rc228767018@nixpkgs.nixlore.dev>
In-Reply-To: <49228.patch.0483ce0eeeb7@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev> <49228.patch.0483ce0eeeb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#discussion_r228767018
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/system-sendmail/default.nix b/pkgs/servers/mail/system-sendmail/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +    exec /run/wrappers/bin/sendmail "$@"
> +  elif [ -x /run/current-system/sw/bin/sendmail ]; then
> +    exec /run/current-system/sw/bin/sendmail "$@"
> +  else
> +    echo "Unable to find system sendmail." >&2
> +    exit 1
> +  fi
> +''

This is very ugly and I'd rather not have something like this in nixpkgs, but I don't know of a better solution right now.
