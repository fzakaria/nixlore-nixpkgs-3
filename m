From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Sat, 05 Jan 2019 10:26:45 +0000
Message-ID: <48337.c451644084@nixpkgs.nixlore.dev>
In-Reply-To: <48337@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#issuecomment-451644084
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than that, it looks good to me.

However, I'm not sure what we should do with `Last-Modified` header. From [RFC 2616, section 13.3.4](https://www.w3.org/Protocols/rfc2616/rfc2616-sec13.html#sec13.3.4):

>      - If both an entity tag and a Last-Modified value have been
>        provided by the origin server, SHOULD use both validators in
>        cache-conditional requests. This allows both HTTP/1.0 and
>        HTTP/1.1 caches to respond appropriately.

I'm a bit nervous about the `SHOULD` here, as user agents in the wild could possibly just use `Last-Modified` and use the cached content instead.

Maybe we could use the ctime in the `Last-Modified` header instead to be absolutely sure.
