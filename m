From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: update script for packages
Date: Mon, 08 May 2017 17:52:05 +0000
Message-ID: <25583.rc115310423@nixpkgs.nixlore.dev>
In-Reply-To: <25583.patch.fa8ee5d09b5b@nixpkgs.nixlore.dev>
References: <25583@nixpkgs.nixlore.dev> <25583.patch.fa8ee5d09b5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25583#discussion_r115310423
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-python-libraries b/maintainers/scripts/update-python-libraries
> @@ -0,0 +1,221 @@
> [...]
> +"""Permitted file extensions. These are evaluated from left to right and the first occurance is returned."""
> +
> +def _get_value(attribute, text):
> +    """Match attribute in text and return it."""
> +    regex = '{}\s+=\s+"(.*)";'.format(attribute)
> +    regex = re.compile(regex)
> +    value = regex.findall(text)
> +    if len(value):

I would say that if `len(value) != 1` it does not seem to be safe. If we find many matches (which should probably not occur in a regular build function), how would we say the first one is the good one ? I think I would prefer to raise an error in such situation.
