From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: remove unused libgcrypt dependency
Date: Sun, 06 Dec 2026 16:25:14 +0000
Message-ID: <573710.c7460710582@nixpkgs.nixlore.dev>
In-Reply-To: <573710@nixpkgs.nixlore.dev>
References: <573710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573710#issuecomment-7460710582
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206162514.Zm-SCxKy0FDyCz07xhqjTWGI4oGsMbVZpF3IkkTYQVI@z>

Sorry for letting you wait so long once again.

We had to switch back to the vendored version of `libxslt` in 27bbdf453d73770f3739cd1e4951bdf9bc66546f (#585754) in the meantime, because our `libxslt` lacked a bunch of security patches and #588273 would have taken to long to reach `master`.

`libxslt` is opt-in via enterprise policies (at runtime) in Chromium since M158 and will be removed for good in M176 (Aug 17, 2027) according to https://developer.chrome.com/docs/web-platform/deprecating-xslt.

Since you are the one spearheading #573961, what the timeline on this?

I can think of two ways to go about this:

- We switch back to our `libxslt` and drop `libgcrypt` from the Chromium closure, now that our `libxslt` is reasonably patched.
- We wait until `libxslt` is removed entirely from the Chromium source August next year.

What do you think?
