From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echoip: Init at unstable-2018-11-20
Date: Sun, 25 Nov 2018 17:28:17 +0000
Message-ID: <50965.c441457120@nixpkgs.nixlore.dev>
In-Reply-To: <50965@nixpkgs.nixlore.dev>
References: <50965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50965#issuecomment-441457120
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the module:
It would be nice indeed, however a use case for this service would be quite niche I think.
Maybe in a follow-up PR?

Regarding the hash:
The issue seems to be because of the submodules in https://github.com/oschwald/geoip2-golang, which are only used for testing.
This is the output of
`nix-prefetch-git --rev 711811 https://github.com/oschwald/geoip2-golang`
```json
{
  "url": "https://github.com/oschwald/geoip2-golang",
  "rev": "7118115686e16b77967cdbf55d1b944fe14ad312",
  "date": "2018-02-22T13:45:52-08:00",
  "sha256": "0zpgpz577rghvgis6ji9l99pq87z5izbgzmnbyn3dy533bayrgpw",
  "fetchSubmodules": false
}
```

And
`nix-prefetch-git --rev 711811 --fetch-submodules https://github.com/oschwald/geoip2-golang`
```json
{
  "url": "https://github.com/oschwald/geoip2-golang",
  "rev": "7118115686e16b77967cdbf55d1b944fe14ad312",
  "date": "2018-02-22T13:45:52-08:00",
  "sha256": "0d3kykb1xqh4a1qkpsbl7bbk1pcffshj2dvp5b3xrhyvxfs2cdxs",
  "fetchSubmodules": true
}
```

I tried to turn the dependency in `deps.nix` into:
```nix
  {
    goPackagePath  = "github.com/oschwald/geoip2-golang";
    fetch = {
      type = "git";
      url = "https://github.com/oschwald/geoip2-golang";
      rev =  "7118115686e16b77967cdbf55d1b944fe14ad312";
      sha256 = "0zpgpz577rghvgis6ji9l99pq87z5izbgzmnbyn3dy533bayrgpw";
      fetchSubmodules = false;
    };
  }
```
But that does not seem to help and submodules are still pulled in.(and, hence, there's a hash mismatch). Any ideas on how to fix this?
