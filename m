From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.9.2 -> 0.9.3
Date: Mon, 22 Oct 2018 09:21:16 +0000
Message-ID: <48627.rc226941182@nixpkgs.nixlore.dev>
In-Reply-To: <48627.rc226880337@nixpkgs.nixlore.dev>
References: <48627@nixpkgs.nixlore.dev> <48627.rc226880337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48627#discussion_r226941182
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/restic/default.nix b/pkgs/tools/backup/restic/default.nix
> @@ -2,20 +2,21 @@
> [...]
> +    sha256 = "0l35pdrq1hhcz3cb2qm267m6846mxfwbl1adk2kp748b2q55pdma";
>    };
>  
> +
>    buildPhase = ''
>      cd go/src/${goPackagePath}
> -    go run build.go
> +    GO111MODULE=on GOCACHE=`mktemp -d` go run -mod=vendor build.go

No, I'm getting either `build flag -mod=vendor only valid when using modules` or `go: cannot use modules with build cache disabled` if I I also remove `-mod=vendor`. It also doesn't work if I remove `GO111MODULE=on`.
