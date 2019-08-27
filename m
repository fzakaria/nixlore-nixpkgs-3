From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: avoid hard-coded requests version (use the nix package version)
Date: Tue, 27 Aug 2019 17:32:52 +0000
Message-ID: <67286.rc318206497@nixpkgs.nixlore.dev>
In-Reply-To: <67286.patch.a1fbd5fe0774@nixpkgs.nixlore.dev>
References: <67286@nixpkgs.nixlore.dev> <67286.patch.a1fbd5fe0774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67286#discussion_r318206497
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
> @@ -56,7 +56,7 @@ buildPythonApplication rec {
>    ];
>  
>    postPatch = ''
> -    substituteInPlace requirements/base.txt --replace "requests==2.20.1" "requests==2.22.0"
> +    substituteInPlace requirements/base.txt --replace "requests==2.20.1" "requests==${requests.version}"

Our version should always be the latest, i say we should just use the compatible operator, and be done with it. (It's the same as saying `requests>=2.2,2.*`. So it will break if requests ever releases a major bump, but should work otherwise. This should prevent us from needing to touch this ever again)
```suggestion
    sed -i '/requests==2/c\requests~=2.2' requirements/base.txt
```
