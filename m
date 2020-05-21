From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Thu, 21 May 2020 12:28:55 +0000
Message-ID: <88488.rc428621406@nixpkgs.nixlore.dev>
In-Reply-To: <88488@nixpkgs.nixlore.dev>
References: <88488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88488#discussion_r428621406
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual.yml b/.github/workflows/manual.yml
> @@ -0,0 +1,40 @@
> +name: actions
> +
> +on:
> +  pull_request:
> +    branches:
> +      - master
> +    paths:

Should we also include `nixos/modules/**`? I had a few cases where module option description broke the manual. Of all PRs we have only a few are touching modules.
