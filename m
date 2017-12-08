From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pd plugins
Date: Fri, 08 Dec 2017 22:49:31 +0000
Message-ID: <32465.rc155894009@nixpkgs.nixlore.dev>
In-Reply-To: <32465.rc155892207@nixpkgs.nixlore.dev>
References: <32465@nixpkgs.nixlore.dev> <32465.rc155892207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32465#discussion_r155894009
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/maxlib/default.nix b/pkgs/applications/audio/pd-plugins/maxlib/default.nix
> @@ -1,28 +1,26 @@
> [...]
> -    url = "mirror://sourceforge/project/pure-data/libraries/maxlib/${name}.tar.gz";
> -    sha256 = "0vxl9s815dnay5r0067rxsfh8f6jbk61f0nxrydzjydfycza7p1w";
> +  src = fetchFromGitHub {
> +    owner = "electrickery";
> +    repo = "pd-maxlib";
> +    rev = "v${version}";
> +    sha256 = "10w9qfgn26lj3zqjksf2r1wsjpf5xy4dx22jay9l6idy9q62mxsn";
>    };

Maybe I'm too gullable, but the readme.md of this source says:
``Please note that Olaf does not maintain this code any longer, so questions and bug-reports should be directed towards me.``
Furthermore it seems like he's only doing bugfixes.
