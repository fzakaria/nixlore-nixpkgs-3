From: "BrianHicks" <BrianHicks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update elm nodepackages
Date: Fri, 11 Oct 2019 13:12:15 +0000
Message-ID: <70962.rc333983274@nixpkgs.nixlore.dev>
In-Reply-To: <70962.rc333943649@nixpkgs.nixlore.dev>
References: <70962@nixpkgs.nixlore.dev> <70962.rc333943649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70962#discussion_r333983274
X-GitHub-Login: BrianHicks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node-packages.json b/pkgs/development/compilers/elm/packages/node-packages.json
> @@ -1,10 +1,10 @@
> [...]
> +    { "elm-upgrade": "0.19.6" },
>      { "elm-analyse": "0.16.3" },
> -    "elm-live",
> -    "elm-xref",
> -    "@elm-tooling/elm-language-server"
> +    { "elm-live": "4.0.1" },
> +    { "elm-xref": "4.0.0" },
> +    { "@elm-tooling/elm-language-server": "1.4.1" }

I'm concerned that I can't follow the commit message guidelines when upgrading everything at once. I think in an ideal world we'd package all of these with separate node2nix invocations—then it doesn't have to be pinned and downstream dependencies updates are isolated.
