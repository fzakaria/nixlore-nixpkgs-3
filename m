From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Sun, 19 May 2019 12:23:26 +0000
Message-ID: <61438.rc285377899@nixpkgs.nixlore.dev>
In-Reply-To: <61438.rc284806172@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.rc284806172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r285377899
X-GitHub-Login: workflow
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

Got it, the last version of `thrift` that scylla seems to compile with is `0.10`, so I added that to `master` nixpkgs. Is this approach legit?
