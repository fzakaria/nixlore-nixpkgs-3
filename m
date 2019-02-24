From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxkit: 2017-07-08 -> v0.6
Date: Sun, 24 Feb 2019 05:10:45 +0000
Message-ID: <52059.rc259603850@nixpkgs.nixlore.dev>
In-Reply-To: <52059.rc259603755@nixpkgs.nixlore.dev>
References: <52059@nixpkgs.nixlore.dev> <52059.rc259603755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52059#discussion_r259603850
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/linuxkit/default.nix b/pkgs/development/tools/misc/linuxkit/default.nix
> @@ -2,28 +2,29 @@
> [...]
> +    sha256 = "12nph1sxgp7l2sb3ar7x8a2rrk2bqphca6snwbcqaqln2ixsh78i";
>    };
>  
>    subPackages = [ "src/cmd/linuxkit" ];
>  
>    preBuild = ''
> -    buildFlagsArray+=("-ldflags" "-X main.GitCommit=${builtins.substring 0 7 rev} -X main.Version=0.0.0")
> +    buildFlagsArray+=("-ldflags" "-X main.GitCommit=${builtins.substring 0 7 rev} -X main.Version=0.6.0")

I just tried using `nix-review` on this PR and I see linuxkit doesn't know what version it is:

```
[nix-shell:~/.cache/nix-review/pr-52059]$ ./results/linuxkit/bin/linuxkit version
linuxkit version unknown
commit: unknown
```
