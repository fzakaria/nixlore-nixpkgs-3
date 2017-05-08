From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: update script for packages
Date: Mon, 08 May 2017 18:05:48 +0000
Message-ID: <25583.rc115313787@nixpkgs.nixlore.dev>
In-Reply-To: <25583.rc115153152@nixpkgs.nixlore.dev>
References: <25583@nixpkgs.nixlore.dev> <25583.rc115153152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25583#discussion_r115313787
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-python-libraries b/maintainers/scripts/update-python-libraries
> @@ -0,0 +1,221 @@
> [...]
> +        return False
> +
> +    if not path.endswith(".nix"):
> +        logging.warning("Path does not end with `.nix`, skipping: {}".format(path))
> +        return False
> +
> +    with open(path, 'r') as f:
> +        text = f.read()

Why would we do that? The purpose here is to only update the version / sha256 of the derivations definition. I think comments from the author are more than welcome (some may tell why tests are skipped).
