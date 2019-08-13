From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: Properly clean up static/shared distinction
Date: Tue, 13 Aug 2019 18:03:41 +0000
Message-ID: <66490.c520942849@nixpkgs.nixlore.dev>
In-Reply-To: <66490@nixpkgs.nixlore.dev>
References: <66490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66490#issuecomment-520942849
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't think dontDisableStatic would be needed at all, `--disable-static` is not being passed to zlib.

@matthewbauer Can you elaborate a bit on that? I thought that's passed in general, is there an exception for zlib somehwere that I could refer to?

> for the same reasons you describe in .pc, I was hoping we could eventually phase those out altogether. There are a few things that rely on this output existing though

I wasn't sure if there's anyone who _wants_ the `zlib.static` output to exist. Do you know if such someone exists?

I didn't find many uses of it; what's the best way to find them all?

> Changing the order seems reasonable though, at least to make things more clear. Not sure why it has that behavior

As far as I can tell, `zlib` has a hand-writen `./configure` script, not autoconf, and I suspect that the logic is that by default it builds both, that they added a `--static` option to build only static, and that later somebody added a `--shared` flag so that you can "turn it back on", and that the order is simply because their command line argument parsing code "grew that way". But I haven't checked.
