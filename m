From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {caddy2,h2o}: use hash of path as ETag in Nix store
Date: Mon, 25 May 2020 04:20:06 +0000
Message-ID: <83111.rc429725310@nixpkgs.nixlore.dev>
In-Reply-To: <83111.rc399706164@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev> <83111.rc399706164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111#discussion_r429725310
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/h2o/nix-store-etag.patch b/pkgs/servers/http/h2o/nix-store-etag.patch
> @@ -0,0 +1,63 @@
> [...]
> ++            ref->_etag.len = sprintf(ref->_etag.buf, "\"%.@nixStoreHashLen@s\"", respath + nix_store_prefix_len);
> ++        }
> ++        free(respath);
> ++    }
> ++
> +     if (ref->_etag.len == 0)
> +         ref->_etag.len = sprintf(ref->_etag.buf, "\"%08x-%zx\"", (unsigned)ref->st.st_mtime, (size_t)ref->st.st_size);
> ++

`h2o_filecache_in_nix_store`, defined below, calls this function with `outbuf = NULL` to check whether a cache entry is in the Nix store. It's possible this could be factored better, but all the ways I could think of doing it were more invasive, and especially we want to benefit from the caching of the E-Tag in `lib/handler/file.c:do_send_file` rather than checking multiple times.
