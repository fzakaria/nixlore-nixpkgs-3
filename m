From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 17 Nov 2017 09:25:18 +0000
Message-ID: <31150.c345190077@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-345190077
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather then having a `foreign-deps`:

```
buildInputs = foreign-deps."${crateName}-${version}" or []
```

I would make a set named `crateOverrides`, where name the name is `crateName` 
and the value is a function that get passed the original attributes:

```nix
{
  carnix = attrs: {
    buildInputs = [ sqlite ];
  };
  made-up-timezone-crate = attrs: lib.optionalAttrs (lib.versionAtLeast attrs.version "1.0")  {
    postPatch = ''
      substituteInPlace lib/zoneinfo.rs \
        --replace "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
    '';
  };
}
```

This set would then be applied to all crates.
We can a have then a default set (`defaultCrateOverrides`) in nixpkgs so most people don't need to provide their own overrides.
