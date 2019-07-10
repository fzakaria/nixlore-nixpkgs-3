From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add mapDir and mapDirFiles
Date: Wed, 10 Jul 2019 11:47:52 +0000
Message-ID: <63871.rc302022617@nixpkgs.nixlore.dev>
In-Reply-To: <63871.patch.be8467f7c709@nixpkgs.nixlore.dev>
References: <63871@nixpkgs.nixlore.dev> <63871.patch.be8467f7c709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63871#discussion_r302022617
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

Why hard-code the `readDir`?

If you change the signature to take the resulting data structure of `readDir` instead of a `Path`, the user can chain multiple invocations (and do other transformations), and the function becomes more composable.
