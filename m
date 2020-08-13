From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Thu, 13 Aug 2020 07:24:45 +0000
Message-ID: <88488.rc469749236@nixpkgs.nixlore.dev>
In-Reply-To: <88488@nixpkgs.nixlore.dev>
References: <88488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88488#discussion_r469749236
X-GitHub-Login: Mic92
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

We have two bots @ofborg and @marvin-mk2. Marvin-mk2 also uses the `/` syntax. Probably we should just stick to that. cc @timokau
