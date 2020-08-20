From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Thu, 20 Aug 2020 13:34:48 +0000
Message-ID: <88488.rc473979086@nixpkgs.nixlore.dev>
In-Reply-To: <88488.rc469749236@nixpkgs.nixlore.dev>
References: <88488@nixpkgs.nixlore.dev> <88488.rc469749236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88488#discussion_r473979086
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual.yml b/.github/workflows/manual.yml
> @@ -0,0 +1,17 @@
> [...]
> +on:
> +  issue_comment:
> +    types: [created]
> +
> +jobs:
> +  manuals:
> +    runs-on: ubuntu-latest
> +    if: github.event.issue.pull_request != '' && contains(github.event.comment.body, '/build-manuals')

You mean stick to the syntax? I picked it for marvin since github doesn't autocomplete @mentions for gh-apps. Note that there are a few other events too that could contain the text (pull request reviews etc) if you care for completeness. Just issue comments is probably good enough for this purpose though.
