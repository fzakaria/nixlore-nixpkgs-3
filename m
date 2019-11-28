From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gvisor: init at 2019-11-14
Date: Thu, 28 Nov 2019 21:42:59 +0000
Message-ID: <73097.rc351931338@nixpkgs.nixlore.dev>
In-Reply-To: <73097.rc351858169@nixpkgs.nixlore.dev>
References: <73097@nixpkgs.nixlore.dev> <73097.rc351858169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73097#discussion_r351931338
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +    # Tell rules_go to use the Go binary found in the PATH
> +    sed -E -i \
> +      -e 's|go_version\s*=\s*"[^"]+",|go_version = "host",|g' \
> +      WORKSPACE
> +
> +    # The gazelle Go tooling needs CA certs
> +    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"

I could do that; opened as #74536 if that's something you'd want to merge.

The reason that `GIT_SSL_CAINFO` isn't enough is because it's not just `git` fetching things; `rules_go` runs a Go binary that fetches sources, which means that it needs to know about SSL certs.  If you're curious: the Go tooling makes a request with `?go-get=1` to see where it should fetch a source from; more details [here](https://golang.org/cmd/go/).
