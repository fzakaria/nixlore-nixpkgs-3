From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gvisor: init at 2019-11-14
Date: Thu, 28 Nov 2019 16:06:49 +0000
Message-ID: <73097.rc351858169@nixpkgs.nixlore.dev>
In-Reply-To: <73097.patch.3147b0a09ec9@nixpkgs.nixlore.dev>
References: <73097@nixpkgs.nixlore.dev> <73097.patch.3147b0a09ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73097#discussion_r351858169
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

This is used during the fetcher phase of `buildBazelPackage`. I assume it's not baked into the binary, right?

Quickly looking through nixpkgs, it seems `pkgs/build-support/build-bazel-package/default.nix` already sets `GIT_SSL_CAINFO=`. Isn't that not enough? What do you think about setting `SSL_CERT_FILE` in there, too, instead of here?
