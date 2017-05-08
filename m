From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: update script for packages
Date: Mon, 08 May 2017 07:12:15 +0000
Message-ID: <25583.rc115185379@nixpkgs.nixlore.dev>
In-Reply-To: <25583.rc115152744@nixpkgs.nixlore.dev>
References: <25583@nixpkgs.nixlore.dev> <25583.rc115152744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25583#discussion_r115185379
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

The GitHub API is indeed also very useful.

I've been thinking of putting together a repo where we list for each package where sources can be found. Something like
```
{ "numpy" :  [
  ("GitHub", { repo = ...; owner =... ; tagRegex = "..."; }),
  ("PyPI", { name = "numpy"}),
], "scipy" : [ ...
],
}
```
Then we can use the different fetchers to build up a list of available versions and files.

Or, we don't make such a list, and just pull everything from each and try to put it together, but then you end up with https://libraries.io. I think that's a nice project, although, as with all projects that pull data and interpret it, it makes mistakes.
