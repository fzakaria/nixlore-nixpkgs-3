From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm-cache-prefetch: allow to fetch multiple lock files into single cache
Date: Sat, 25 Jul 2026 20:17:09 +0000
Message-ID: <545734.rc3650947336@nixpkgs.nixlore.dev>
In-Reply-To: <545734.patch.d0960c00e52e@nixpkgs.nixlore.dev>
References: <545734@nixpkgs.nixlore.dev> <545734.patch.d0960c00e52e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545734#discussion_r3650947336
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260725201709.J0llRCsxqG0Nz2mhPIMUK9JGCIW-ErMMRLA9RA9vy3w@z>

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/cacache.rs b/pkgs/build-support/node/prefetch-npm-deps/src/cacache.rs
> @@ -126,25 +208,239 @@ impl Cache {
> [...]
> +        let new_line = format!(
> +            "{:x}\t{serialized}",
> +            Sha1::new().chain(&serialized).finalize()
> +        );
> +
> +        // Serialise upserts to the same bucket file across rayon threads.
> +        let lock = self.bucket_lock(&index_path);
> +        let _guard = lock.lock().unwrap();

See above, I don't think this lock protects us from anything in this current state?
