From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: disable default go module proxy
Date: Sat, 12 Oct 2019 19:09:28 +0000
Message-ID: <71049.rc334249859@nixpkgs.nixlore.dev>
In-Reply-To: <71049.patch.589d4ff23266@nixpkgs.nixlore.dev>
References: <71049@nixpkgs.nixlore.dev> <71049.patch.589d4ff23266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71049#discussion_r334249859
X-GitHub-Login: kalbasit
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

Have you tried simply removing the entire `$GOPATH/pkg/sumdb` directory instead? If we turn off GOPROXY, we might end up with a diverging result from Go 1.13 used outside of nixpkgs. Context: https://github.com/kubernetes/test-infra/pull/13918
