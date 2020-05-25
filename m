From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {caddy2,h2o}: use hash of path as ETag in Nix store
Date: Mon, 25 May 2020 04:17:52 +0000
Message-ID: <83111.rc429724997@nixpkgs.nixlore.dev>
In-Reply-To: <83111.rc429721663@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev> <83111.rc429721663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111#discussion_r429724997
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/h2o/nix-store-etag.patch b/pkgs/servers/http/h2o/nix-store-etag.patch
> @@ -0,0 +1,137 @@
> [...]
> ++         *       -> /nix/store/00000000000000000000000000000000-riot-web
> ++         *
> ++         * We check ref->_path for the prefix before calling realpath to
> ++         * avoid the overhead of the multiple syscalls involved (yes,
> ++         * it's measurable!) */
> ++        char *respath = NULL;
> ++        if (strncmp(ref->_path, nix_store_prefix, nix_store_prefix_len) == 0 ||
> ++            ((respath = realpath(respath, NULL)) != NULL &&

Oops. Yes, you're right; I guess the test is working because it has a direct `/nix/store` prefix rather than going through a symlink, so it benefits from the happy-path optimization. I'll correct the patch and extend the test to check this case tomorrow.
