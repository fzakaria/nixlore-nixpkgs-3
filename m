From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Thu, 16 May 2019 16:59:14 +0000
Message-ID: <61438.rc284806172@nixpkgs.nixlore.dev>
In-Reply-To: <61438.patch.72330fc275a7@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.patch.72330fc275a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r284806172
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/scylladb/default.nix b/pkgs/servers/scylladb/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +}:
> +let
> +  thriftNixpkgs = builtins.fetchGit {
> +    name = "thrift-0.10";
> +    url = https://github.com/nixos/nixpkgs/;
> +    rev = "fbaa12bad90e3c8726a5427fdd981dc60c7f08ff";
> +  };
> +  thriftPkgs = import thriftNixpkgs {};

You can't do stuff like this in nixpkgs, you need to make the package work with master nixpkgs.
