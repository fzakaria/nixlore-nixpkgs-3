From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add mapDir and mapDirFiles
Date: Thu, 11 Jul 2019 01:27:22 +0000
Message-ID: <63871.rc302332305@nixpkgs.nixlore.dev>
In-Reply-To: <63871.rc302022617@nixpkgs.nixlore.dev>
References: <63871@nixpkgs.nixlore.dev> <63871.rc302022617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63871#discussion_r302332305
X-GitHub-Login: deliciouslytyped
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

My intention is to have a convenience function that lets you apply a function to a directory without having to do anything else, but sure, I don't see why I couldn't make another utility function that does what you said - and then use that to implement the convenience function.
