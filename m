From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: update script for packages
Date: Mon, 08 May 2017 18:56:14 +0000
Message-ID: <25583.rc115325598@nixpkgs.nixlore.dev>
In-Reply-To: <25583.rc115153152@nixpkgs.nixlore.dev>
References: <25583@nixpkgs.nixlore.dev> <25583.rc115153152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25583#discussion_r115325598
X-GitHub-Login: Mic92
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

to avoid things like this when parsing existing files:

```
# FIXME: bla
#version = "1.2.3";
version = 1.2.2;
```

I did not meant to say, they should be stripped from the original file.
