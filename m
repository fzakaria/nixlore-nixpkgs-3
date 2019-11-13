From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.2.3 -> 0.2.4
Date: Wed, 13 Nov 2019 10:14:18 +0000
Message-ID: <72212.c553334649@nixpkgs.nixlore.dev>
In-Reply-To: <72212@nixpkgs.nixlore.dev>
References: <72212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72212#issuecomment-553334649
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we stick to not running tests, could you add an explicite cmake flag with a comment :

```nix
  cmakeFlags = [
    "-DCMAKE_BUILD_TYPE=RELWITHDEBINFO"
    "-DDOWNLOAD_OBJECTS=OFF"
    "-DDOWNLOAD_TITLE_SEQUENCES=OFF"
    "-DWITH_TESTS=OFF" # requires GTest and fetching replays
  ];
```

---

OTOH you should be able to use `gtest` from nixpkgs by passing another cmake flag `-DSYSTEM_GTEST` (look at ceph package for example) and fetch replays like other modules.
But you would need to check locally if some other problems arise by running tests, the time it takes, etc.
