From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add mapDir and mapDirFiles
Date: Fri, 28 Jun 2019 19:31:34 +0000
Message-ID: <63871.rc298723038@nixpkgs.nixlore.dev>
In-Reply-To: <63871.patch.be8467f7c709@nixpkgs.nixlore.dev>
References: <63871@nixpkgs.nixlore.dev> <63871.patch.be8467f7c709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63871#discussion_r298723038
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -42,4 +44,24 @@
> [...]
> +  filterMapDir = filter: f: path:
> +    #Sets are lexically sorted by key
> +    let files = builtins.readDir path;
> +        matches = lib.filterAttrs filter files;
> +    in
> +      builtins.mapAttrs (n: v: f (path + ("/" + n)) v) matches;
> +
> +  # mapDirFiles :  f : ( name : String -> type : String -> a )

You sure the type of `f` is correct?
