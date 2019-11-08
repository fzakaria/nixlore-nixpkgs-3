From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cglm: init at 0.6.0
Date: Fri, 08 Nov 2019 08:18:16 +0000
Message-ID: <73019.rc344029990@nixpkgs.nixlore.dev>
In-Reply-To: <73019.patch.fda74d97d59c@nixpkgs.nixlore.dev>
References: <73019@nixpkgs.nixlore.dev> <73019.patch.fda74d97d59c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73019#discussion_r344029990
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cglm/default.nix b/pkgs/development/libraries/cglm/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "recp";
> +    repo = "cglm";
> +    rev = "v${version}";
> +    sha256 = "02z6zpdgli43y9bh9an643w5vxgn89kk2771zk5mdl6hdk45yzkq";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];

```suggestion
  nativeBuildInputs = [ pkgconfig autoreconfHook ];
```
