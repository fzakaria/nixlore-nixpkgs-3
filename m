From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototool: init at 1.8.0
Date: Mon, 01 Jul 2019 03:24:46 +0000
Message-ID: <63887.rc298871314@nixpkgs.nixlore.dev>
In-Reply-To: <63887.rc298842001@nixpkgs.nixlore.dev>
References: <63887@nixpkgs.nixlore.dev> <63887.rc298842001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63887#discussion_r298871314
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/prototool/default.nix b/pkgs/development/tools/prototool/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0m6g5p3jyf0ja5j9rqmw8mhipdqxk7rcxm0plmh65bxk1n22fzjc";
> +  };
> +
> +  modSha256 = "0l4nqb1c1lqqk70l9qwib1azavxlwghi2fv5siwrr5zw4jysz5ml";
> +
> +  subPackages = [ "cmd/prototool" ];

Without this it install other unneeded(?) subpackages
```
🗁  v3apdskhafw22qkv8qyj41x24p4rfw30-prototool-1.8.0
└── 🗁  bin
   ├── 🗋  excited
   ├── 🗋  gen-prototool-bash-completion
   ├── 🗋  gen-prototool-manpages
   ├── 🗋  gen-prototool-zsh-completion
   └── 🗋  prototool
```
even upstream only ships cmd/prototool: 
https://github.com/uber/prototool/blob/454821971ee046298879b9c17d4ab1bdd2a6cee8/Makefile#L109-L110
https://github.com/uber/prototool/blob/454821971ee046298879b9c17d4ab1bdd2a6cee8/Dockerfile#L64-L66
