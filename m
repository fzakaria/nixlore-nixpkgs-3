From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: update script for packages
Date: Tue, 09 May 2017 19:56:55 +0000
Message-ID: <25583.rc115586989@nixpkgs.nixlore.dev>
In-Reply-To: <25583.rc115153152@nixpkgs.nixlore.dev>
References: <25583@nixpkgs.nixlore.dev> <25583.rc115153152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25583#discussion_r115586989
X-GitHub-Login: FRidh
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

Then I get names but I won't know where the packages reside nor whether I can actually replace the fields.
