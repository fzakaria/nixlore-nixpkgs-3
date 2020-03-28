From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {caddy2,h2o}: use hash of path as ETag in Nix store
Date: Sat, 28 Mar 2020 21:32:45 +0000
Message-ID: <83111.rc399712098@nixpkgs.nixlore.dev>
In-Reply-To: <83111.patch.ccbd39103840@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev> <83111.patch.ccbd39103840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111#discussion_r399712098
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/h2o/nix-store-etag.patch b/pkgs/servers/http/h2o/nix-store-etag.patch
> @@ -0,0 +1,63 @@
> [...]
> ++    if (ref->_etag.len == 0 && ref->st.st_mtime == 1) {
> ++        /* likely Nix store path, resolve link and check */
> ++        static const char nix_store_prefix[] = "@nixStoreDir@/";
> ++        static const size_t nix_store_prefix_len = sizeof(nix_store_prefix) - 1;
> ++        char *respath = realpath(ref->_path, NULL);
> ++        if (respath != NULL && strncmp(respath, nix_store_prefix, nix_store_prefix_len) == 0) {
> ++            /* set etag to store path hash */
> ++            ref->_etag.len = sprintf(ref->_etag.buf, "\"%.@nixStoreHashLen@s\"", respath + nix_store_prefix_len);

I'd probably use `snprintf()` here to avoid overflowing `ref->_etag.buf` or are you absolutely certain that `ref->_etag.buf` will *always* be sufficiently allocated?
