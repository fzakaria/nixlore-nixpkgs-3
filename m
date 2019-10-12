From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: disable default go module proxy
Date: Sat, 12 Oct 2019 21:08:07 +0000
Message-ID: <71049.rc334253482@nixpkgs.nixlore.dev>
In-Reply-To: <71049.rc334249859@nixpkgs.nixlore.dev>
References: <71049@nixpkgs.nixlore.dev> <71049.rc334249859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71049#discussion_r334253482
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -48,6 +48,13 @@ let
> 
>      GO111MODULE = "on";
> 
> +    # Disable proxying to checksum database. Since Golang 1.13, go uses
> +    # proxy.golang.org as default GOPROXY, and it will cache the latest signed
> +    # tree size and tree hash in $GOPATH/pkg/sumdb/<sumdb-name>/latest, hence

sure, I'm going to try it; but IIUC the test-infra issue was because the jsonpatch retagged the repository
