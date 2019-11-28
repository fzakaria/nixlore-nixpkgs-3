From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gvisor: init at 2019-11-14
Date: Thu, 28 Nov 2019 22:00:01 +0000
Message-ID: <73097.rc351933504@nixpkgs.nixlore.dev>
In-Reply-To: <73097.rc351858169@nixpkgs.nixlore.dev>
References: <73097@nixpkgs.nixlore.dev> <73097.rc351858169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73097#discussion_r351933504
X-GitHub-Login: flokli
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

Thanks for the explanation :-)

#74536 was merged - can you remove the line from here?
