From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: 0.2.19 -> 0.2.20 (mpris enabled)
Date: Sat, 09 Nov 2019 20:13:04 +0000
Message-ID: <73042.c552133274@nixpkgs.nixlore.dev>
In-Reply-To: <73042@nixpkgs.nixlore.dev>
References: <73042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73042#issuecomment-552133274
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this version bump my `spotifyd` service failed with

```
[ERROR] Caught panic with message: called `Result::unwrap()` on an `Err` value: Error("EOF while parsing a value", line: 1, column: 0)
```

The fix was to clear out the `/var/spotifyd/cache` directory. I guess the old cache was not compatible with the new version. Is there any way we can ensure that the cache is cleared when upgrading versions?

EDIT: Or perhaps we should ask upstream to fix this problem?
