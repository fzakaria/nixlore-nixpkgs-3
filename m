From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nginx: Clear Last-Modified if ETag is from store
Date: Mon, 30 Dec 2019 13:31:40 +0000
Message-ID: <76697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76697
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I've suspected a [while ago](https://github.com/NixOS/nixpkgs/pull/48337#issuecomment-495072764):

> Heads-up everyone: After testing this in a few production instances, it seems that some browsers still get cache hits for new store paths (and changed contents) for some reason. I highly suspect that it might be due to the last-modified header (as mentioned in https://github.com/NixOS/nixpkgs/pull/48337#issuecomment-451644084).
>
> Going to test this with `last-modified` disabled for a little while and if this is the case I think we should improve that patch by disabling `last-modified` if serving from a store path.

[Much earlier](https://github.com/NixOS/nixpkgs/pull/48337#issuecomment-451644084) when I reviewed the patch, I wrote this:

> Other than that, it looks good to me.
>
> However, I'm not sure what we should do with Last-Modified header.
> From RFC 2616, section 13.3.4:
>
> > - If both an entity tag and a Last-Modified value have been
> >  provided by the origin server, SHOULD use both validators in
> >  cache-conditional requests. This allows both HTTP/1.0 and
> >  HTTP/1.1 caches to respond appropriately.
>
> I'm a bit nervous about the `SHOULD` here, as user agents in the wild could possibly just use `Last-Modified` and use the cached content instead.

Unfortunately, I didn't pursue this any further back then because @pbogdan [noted](https://github.com/NixOS/nixpkgs/pull/48337#issuecomment-451646135) the following:

> Hmm, could they (assuming they are conforming):
>
> > * If an entity tag has been provided by the origin server, MUST
> >   use that entity tag in any cache-conditional request (using If-
> >   Match or If-None-Match).

Since running with this patch in some deployments, I found that both Firefox and Chrome/Chromium do **NOT** re-validate against the ETag if the `Last-Modified` header is still the same.

So I wrote a small NixOS VM test with Geckodriver to have a test case which is closer to the real world and I indeed was able to reproduce this.

Whether this is actually a bug in Chrome or Firefox is an entirely different issue and even IF it is the fault of the browsers and it is fixed at some point, we'd still need to handle this for older browser versions.

Apart from clearing the header, I also recreated the patch by using a plain `git diff` with a small description on top. This should make it easier for future authors to work on that patch.

Cc: @juskrey

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76697
base-commit: 0b960bccd730820afca51d6a9f8e1e2414575a47
