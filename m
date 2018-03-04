From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Replace `assert` with `meta.broken`
Date: Sun, 04 Mar 2018 08:28:10 +0000
Message-ID: <36229.c370211186@nixpkgs.nixlore.dev>
In-Reply-To: <36229@nixpkgs.nixlore.dev>
References: <36229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36229#issuecomment-370211186
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find that I run into a bad interaction of having asserts at the top level of a package expression with overrides. Namely, if an assert fires due to an a change from an overlay, then a future use of `.override` on that package which would normally pass the assert doesn't work. An example (not that I actually want to remove http2 support, but can't remember which package I was working with when this bit me):
```
# in an overlay
self: super: {
  nghttp2 = null; # causes curl to fire assert, as curl defaults http2Support to true
  curl = super.curl.override { http2Support = false; } # doesn't fix the issue; happens too late
}
```
The only way I've found to fix this is to make the assert lazier by placing it right before nghttp2 is used, i.e. replace
```
optional http2Support nghttp2 ++
```
with
```
optional http2Support (assert nghttp2 != null; nghttp2) ++
```

While I do like having these checks, it's a bit annoying to have to manually lazy-ify each one. I hope a better design here can avoid this problem; I haven't spent the time to read through this thread and all the proposals, but for example I think something like https://github.com/NixOS/nixpkgs/issues/36229#issuecomment-370138378 might still be prone to this issue.
