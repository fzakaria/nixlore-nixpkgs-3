From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost17x: 1.7.1 -> 1.7.2
Date: Sun, 29 Mar 2020 16:35:20 +0000
Message-ID: <83419.c605663613@nixpkgs.nixlore.dev>
In-Reply-To: <83419@nixpkgs.nixlore.dev>
References: <83419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83419#issuecomment-605663613
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inside the package, it just specifies `boost`, but at the top-level in `all-packages.nix`, `rippled` is defined like this:

```nix
  rippled = callPackage ../servers/rippled {
    boost = boost17x;
  };
```

So it is getting updated here :) 

Using the unversioned name inside the `default.nix` allows the caller (distribution / overlay) to easily override the `boost` that it builds with consistently across the distribution, so pins are generally specified there rather than scattered across the individual files.  I'd see if they have a patch upstream for support, and if not change it to `boost171` with a comment explaining the error on `boost 1.72`.
