From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {caddy2,h2o}: use hash of path as ETag in Nix store
Date: Mon, 25 May 2020 04:45:38 +0000
Message-ID: <83111.c633373589@nixpkgs.nixlore.dev>
In-Reply-To: <83111@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111#issuecomment-633373589
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, for some reason my reply to https://github.com/NixOS/nixpkgs/pull/83111#discussion_r429723274 isn't showing up here, so I'll post it inline:

> `h2o_filecache_in_nix_store`, defined below, calls this function with `outbuf = NULL` to check whether a cache entry is in the Nix store. It's possible this could be factored better, but all the ways I could think of doing it were more invasive, and especially we want to benefit from the caching of the E-Tag in `lib/handler/file.c:do_send_file` rather than checking multiple times.
