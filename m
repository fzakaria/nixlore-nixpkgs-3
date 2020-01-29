From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Wed, 29 Jan 2020 16:29:01 +0000
Message-ID: <78772.rc372490299@nixpkgs.nixlore.dev>
In-Reply-To: <78772.r350238184@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.r350238184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r372490299
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/subunit/default.nix b/pkgs/development/libraries/subunit/default.nix
> @@ -1,14 +1,16 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "testing-cabal";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1hk5v8gg5azwrc079xqigj0sp6qm47vzg1qwjbvb8dbjwlg75rvz";
>    };
>  
>    nativeBuildInputs = [ pkgconfig ];

not part of your changes, but the canonical `pkg-config` name is preferred
```suggestion
  nativeBuildInputs = [ pkg-config ];
```
