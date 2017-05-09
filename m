From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: update script for packages
Date: Tue, 09 May 2017 20:01:05 +0000
Message-ID: <25583.rc115587977@nixpkgs.nixlore.dev>
In-Reply-To: <25583.rc115584431@nixpkgs.nixlore.dev>
References: <25583@nixpkgs.nixlore.dev> <25583.rc115584431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25583#discussion_r115587977
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-python-libraries b/maintainers/scripts/update-python-libraries
> @@ -0,0 +1,221 @@
> [...]
> +    if not new_sha256:
> +        logging.warning("Path has no valid file available: {}".format(path))
> +        return False
> +
> +    if new_version != version:
> +
> +        text = _replace_value('version', new_version, text)
> +        text = _replace_value('sha256', new_sha256, text)

I wasn't aware of it, and it looks like a good building block. It seems to require the `meta.position` attribute that the common-updater requires. For the use case here I think the regex in combination with a target file/folder is simpler.
