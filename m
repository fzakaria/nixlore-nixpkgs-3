From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: update script for packages
Date: Sun, 07 May 2017 20:13:14 +0000
Message-ID: <25583.rc115152744@nixpkgs.nixlore.dev>
In-Reply-To: <25583.patch.fa8ee5d09b5b@nixpkgs.nixlore.dev>
References: <25583@nixpkgs.nixlore.dev> <25583.patch.fa8ee5d09b5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25583#discussion_r115152744
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-python-libraries b/maintainers/scripts/update-python-libraries
> @@ -0,0 +1,221 @@
> [...]
> +def _fetch_page(url):
> +    r = requests.get(url)
> +    if r.status_code == requests.codes.ok:
> +        return r.json()
> +    else:
> +        logging.warning("Request for {} failed".format(url))
> +
> +def _get_latest_version(package, extension):

future: github tags via API: https://api.github.com/repos/Mic92/python-mpd2/tags
