From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add mapDir and mapDirFiles
Date: Fri, 28 Jun 2019 19:18:07 +0000
Message-ID: <63871.rc298719231@nixpkgs.nixlore.dev>
In-Reply-To: <63871.rc298646505@nixpkgs.nixlore.dev>
References: <63871@nixpkgs.nixlore.dev> <63871.rc298646505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63871#discussion_r298719231
X-GitHub-Login: deliciouslytyped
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

Ok I added some documentation. Is it good?
