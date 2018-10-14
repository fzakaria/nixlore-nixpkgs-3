From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Sun, 14 Oct 2018 19:24:22 +0000
Message-ID: <48337.c429654471@nixpkgs.nixlore.dev>
In-Reply-To: <48337@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#issuecomment-429654471
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Come to think of it, there is a concern: if Nix store path contains impure symlinks outside of Nix store, and Nginx has `disable_symlinks off;` set, this patch will cause such symlinked path to be cached indefinitely.

Meaning, my assumption was that if `root` is in Nix store, it will only contain symlinks (if any) that point inside of Nix store. Is that a valid assumption to make?

Situation is complicated by the fact that `ngx_http_set_etag` function doesn't really have access to path of the file that it's going to serve, only to its last modified time and content length.

If this is undesirable, I think I have an idea how to make it work while keeping patch relatively small and contained: make sure that last modified time is 1970-01-01 00:00:00 before checking if root is in Nix store.
