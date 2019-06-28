From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add mapDir and mapDirFiles
Date: Fri, 28 Jun 2019 15:37:11 +0000
Message-ID: <63871.rc298646505@nixpkgs.nixlore.dev>
In-Reply-To: <63871.patch.be8467f7c709@nixpkgs.nixlore.dev>
References: <63871@nixpkgs.nixlore.dev> <63871.patch.be8467f7c709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63871#discussion_r298646505
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -42,4 +44,13 @@
>                type = (builtins.readDir parent).${base} or null;
>            in file == /. || type == "directory";
>      in go (if isDir then file else parent);
> +
> +  mapDir = filter: f: path:

Should be called something like `filterMapDir`
