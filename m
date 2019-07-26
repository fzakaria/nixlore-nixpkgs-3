From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxkit: 2017-07-08 -> 0.7
Date: Fri, 26 Jul 2019 04:33:49 +0000
Message-ID: <65359.rc307585050@nixpkgs.nixlore.dev>
In-Reply-To: <65359.rc307187597@nixpkgs.nixlore.dev>
References: <65359@nixpkgs.nixlore.dev> <65359.rc307187597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65359#discussion_r307585050
X-GitHub-Login: nicknovitski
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

Makes sense.  It ends up looking like this, which doesn't seem so bad.
```
% result-bin/bin/linuxkit version
linuxkit version v0.7
commit: unknown
```
