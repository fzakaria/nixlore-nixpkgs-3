From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update elm nodepackages
Date: Fri, 11 Oct 2019 11:58:44 +0000
Message-ID: <70962.rc333955658@nixpkgs.nixlore.dev>
In-Reply-To: <70962.rc333943649@nixpkgs.nixlore.dev>
References: <70962@nixpkgs.nixlore.dev> <70962.rc333943649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70962#discussion_r333955658
X-GitHub-Login: turboMaCk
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

so far I was always upgrading all of the dependecies and pinning only those which were failing. it's definitely a trade-off and we should consider pinning everything. My point would be that it's hard to keep track of new versions of every individual dependecy and it would make sense to try to keep as much up to date as possible by simply forcing upgrades when new stuff is added. Obvious downside is that it means you always need to test that everything is building when you add anything new but I belive `@GrahamcOfBorg ` would fail in case something can't be build after upgrade.
