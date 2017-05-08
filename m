From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: update script for packages
Date: Mon, 08 May 2017 19:06:41 +0000
Message-ID: <25583.rc115327831@nixpkgs.nixlore.dev>
In-Reply-To: <25583.rc115315190@nixpkgs.nixlore.dev>
References: <25583@nixpkgs.nixlore.dev> <25583.rc115315190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25583#discussion_r115327831
X-GitHub-Login: FRidh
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

For correctness I think we should use the extension, but my recycled `extract_relevant_nix_data` needs some work then, though not much.
