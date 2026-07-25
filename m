From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm-cache-prefetch: allow to fetch multiple lock files into single cache
Date: Sat, 25 Jul 2026 20:14:42 +0000
Message-ID: <545734.rc3650943789@nixpkgs.nixlore.dev>
In-Reply-To: <545734.patch.d0960c00e52e@nixpkgs.nixlore.dev>
References: <545734@nixpkgs.nixlore.dev> <545734.patch.d0960c00e52e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545734#discussion_r3650943789
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260725201442.JzbFDyHQhOuUInu7fjLO4fU4Q-lb1wcViZPExMZblw8@z>

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/cacache.rs b/pkgs/build-support/node/prefetch-npm-deps/src/cacache.rs
> @@ -39,26 +43,118 @@ pub(super) struct Options {
>      pub(super) compress: bool,
>  }
> 
> -pub struct Cache(PathBuf);
> +pub struct Cache {
> +    path: PathBuf,
> +    /// Per-bucket-file locks to serialise concurrent upserts within one process (rayon threads).
> +    locks: Mutex<HashMap<PathBuf, Arc<Mutex<()>>>>,

I don't think we need this, the prefetcher didn't have concurrency and this PR doesn't add it.

I think  the robot got confused because I mentioned the possibility of running prefetchers in parallel, which an in-process mutex wouldn't help with. It could help eventually, if we added the possibility of prefetching multiple lockfiles simultaneously and parallelizing on that.
