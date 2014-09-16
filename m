From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-* and fetch* improvements
Date: Tue, 16 Sep 2014 17:52:20 +0000
Message-ID: <4107.c55784134@nixpkgs.nixlore.dev>
In-Reply-To: <4107@nixpkgs.nixlore.dev>
References: <4107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4107#issuecomment-55784134
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, then I should probably invert this and make all the `fetch*` functions check certificates. Right now, this what we have in `fetchbzr`:

```
bzr -Ossl.cert_reqs=none export -r "$rev" --format=dir "$out" "$url"
```

And for `fetchurl`:

```
curl="curl \
 --location --max-redirs 20 \
 --retry 3
 --disable-epsv \
 --cookie-jar cookies \
 --insecure \
 $curlOpts \
 $NIX_CURL_FLAGS"
```

And `fetchzip` is layered on top of `fetchurl`, so the same applies there.

We should make the behavior consistent, and then provide an easy way to supply a .pem file from `fetch*` and `nix-prefetch-*`.
