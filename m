From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashtop: init at 0.8.23
Date: Sun, 03 May 2020 21:20:41 +0000
Message-ID: <86673.rc419161897@nixpkgs.nixlore.dev>
In-Reply-To: <86673.patch.ddaa1ccaa421@nixpkgs.nixlore.dev>
References: <86673@nixpkgs.nixlore.dev> <86673.patch.ddaa1ccaa421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86673#discussion_r419161897
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/bashtop/default.nix b/pkgs/tools/system/bashtop/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "aristocratos";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0y6yxm2vmbz0373cfdl6mjh8vhs0r0wcng82n304klx90qxg3ljp";
> +  };
> +
> +  buildInputs = [ bash_5 curl lm_sensors procps-ng sysstat ];

```suggestion
  buildInputs = [ bash_5 curl lm_sensors procps sysstat ];
```

Sorry, forgot to suggest this change, too.
