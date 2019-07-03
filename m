From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lsb-release: Fix/replace with a custom Bash script
Date: Wed, 03 Jul 2019 20:34:26 +0000
Message-ID: <64258.rc300143347@nixpkgs.nixlore.dev>
In-Reply-To: <64258.rc300110489@nixpkgs.nixlore.dev>
References: <64258@nixpkgs.nixlore.dev> <64258.rc300110489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64258#discussion_r300143347
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lsb-release/lsb_release.sh b/pkgs/os-specific/linux/lsb-release/lsb_release.sh
> @@ -0,0 +1,144 @@
> [...]
> +  shift
> +done
> +
> +#  Read our variables.
> +if [[ -e /etc/os-release ]]; then
> +  . /etc/os-release
> +else
> +  echo "/etc/os-release is not present.  Aborting" >&2

Don't think so - I also noticed it, but I ignored if for now, but two spaces does seem strange... :)
(Except for Emacs users, IIRC)
