From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: update script for packages
Date: Tue, 09 May 2017 09:15:27 +0000
Message-ID: <25583.rc115442673@nixpkgs.nixlore.dev>
In-Reply-To: <25583.rc115153152@nixpkgs.nixlore.dev>
References: <25583@nixpkgs.nixlore.dev> <25583.rc115153152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25583#discussion_r115442673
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

If you want to avoid such situations, I would prefer that the matching regex looks more like:

```python
'^\s*{}\s+=\s+"(.*)";'.format(attribute)
```
