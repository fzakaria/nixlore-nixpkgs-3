From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: update script for packages
Date: Mon, 08 May 2017 18:20:31 +0000
Message-ID: <25583.rc115317316@nixpkgs.nixlore.dev>
In-Reply-To: <25583.patch.fa8ee5d09b5b@nixpkgs.nixlore.dev>
References: <25583@nixpkgs.nixlore.dev> <25583.patch.fa8ee5d09b5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25583#discussion_r115317316
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-python-libraries b/maintainers/scripts/update-python-libraries
> @@ -0,0 +1,221 @@
> [...]
> +    # If we use a wheel, then we need to request a wheel as well
> +    format = _get_value('format', text)
> +    if format == 'wheel':
> +        extension = ".whl"
> +    else:
> +        url = _get_value("url", text)
> +        if url:
> +            extension = os.path.splitext(url)[1]

Since the `extension` parameter do not seem to be used in the `_get_latest_version` function, computing it is not worthed. Also, this would miss the `.tar.*` like extensions.
