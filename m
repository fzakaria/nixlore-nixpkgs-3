From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxkit: 2017-07-08 -> 0.7
Date: Thu, 25 Jul 2019 08:59:40 +0000
Message-ID: <65359.rc307187597@nixpkgs.nixlore.dev>
In-Reply-To: <65359.patch.e65244ee568e@nixpkgs.nixlore.dev>
References: <65359@nixpkgs.nixlore.dev> <65359.patch.e65244ee568e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65359#discussion_r307187597
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/linuxkit/default.nix b/pkgs/development/tools/misc/linuxkit/default.nix
> @@ -1,29 +1,29 @@
> [...]
>      sha256 = "150y7hnjhi81iik7np27y5466ldaackq72mpi7vmybbl7vr1wgw4";
>    };
>  
>    subPackages = [ "src/cmd/linuxkit" ];
>  
>    preBuild = ''
> -    buildFlagsArray+=("-ldflags" "-X main.GitCommit=${builtins.substring 0 7 rev} -X main.Version=0.0.0")
> +    buildFlagsArray+=("-ldflags" "-X main.GitCommit=${src.rev} -X main.Version=v${version}")

For the sake of automatic updates via @r-ryantm I would just keep the GitCommit empty here so we don't need to update the revision ourself.
