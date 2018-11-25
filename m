From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echoip: Init at unstable-2018-11-20
Date: Sun, 25 Nov 2018 22:49:42 +0000
Message-ID: <50965.c441481109@nixpkgs.nixlore.dev>
In-Reply-To: <50965@nixpkgs.nixlore.dev>
References: <50965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50965#issuecomment-441481109
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvolosatovs 

Looking at the `buildGoPackage` source, this looks pertinent:

```nix
dep2src = goDep:
    {
      inherit (goDep) goPackagePath;
      src = if goDep.fetch.type == "git" then
        fetchgit {
          inherit (goDep.fetch) url rev sha256;
        }
...
```

It doesn't care about `fetchSubmodules = false;`. That's probably something we should fix in the future.

If you want to you can work around this by changing the fetch type to `FromGitHub` which will use a github archive without any submodules.

```nix
 {
    goPackagePath  = "github.com/oschwald/geoip2-golang";
    fetch = {
      type = "FromGitHub";
      owner = "oschwald";
      repo = "geoip2-golang";
      rev =  "7118115686e16b77967cdbf55d1b944fe14ad312";
      sha256 = "0zpgpz577rghvgis6ji9l99pq87z5izbgzmnbyn3dy533bayrgpw";
    };
  }
```

(hash retrieved from `nix-prefetch-github`)
