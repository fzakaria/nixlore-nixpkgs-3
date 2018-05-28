From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/scripts/update-python-libraries: support fetchFromGitHub
Date: Mon, 28 May 2018 06:50:39 +0000
Message-ID: <41149.rc191124238@nixpkgs.nixlore.dev>
In-Reply-To: <41149.patch.c663436531f2@nixpkgs.nixlore.dev>
References: <41149@nixpkgs.nixlore.dev> <41149.patch.c663436531f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41149#discussion_r191124238
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-python-libraries b/maintainers/scripts/update-python-libraries
> @@ -169,7 +182,24 @@ def _get_latest_version_pypi(package, extension, current_version, target):
> [...]
> +        release = github.get_user(owner).get_repo(repo).get_latest_release()
> +        tag = release.tag_name
> +        # TODO: more fine-grained parsing, possibly using the info from the 'rev' attribute
> +        if tag[0] == 'v':
> +            version = tag[1:]
> +        else:
> +            version = tag
> +        sha256 = nix_prefetch_github(owner=owner, repo=repo, rev=tag)['sha256']

Why is `nix_prefetch_github` needed? The API does not offer sha256? Or is it because it does the choosing between zip and git?
