From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add mapDir and mapDirFiles
Date: Thu, 11 Jul 2019 11:15:33 +0000
Message-ID: <63871.rc302489326@nixpkgs.nixlore.dev>
In-Reply-To: <63871.rc302022617@nixpkgs.nixlore.dev>
References: <63871@nixpkgs.nixlore.dev> <63871.rc302022617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63871#discussion_r302489326
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -42,4 +44,25 @@
> [...]
> +  #              -> ( Path -> String -> a )
> +  #              -> Path
> +  #              -> { Path = a }
> +  # This maps a function `f` over the entries filtered by `filter` in a directory located at `path`. 
> +  # It doesn't recurse over subdirectories.
> +  filterMapDir = filter: f: path:
> +    #Sets are lexically sorted by key
> +    let files = builtins.readDir path;

I’d argue it’s still convenient, as long as the usage is in the example. We already have waaaay too many non-composing functions in lib
