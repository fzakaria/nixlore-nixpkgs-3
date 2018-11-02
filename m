From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: 1.5 -> 1.6 (!!!!)
Date: Fri, 02 Nov 2018 23:04:22 +0000
Message-ID: <49649.rc230530387@nixpkgs.nixlore.dev>
In-Reply-To: <49649.patch.f387d757c506@nixpkgs.nixlore.dev>
References: <49649@nixpkgs.nixlore.dev> <49649.patch.f387d757c506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49649#discussion_r230530387
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -2,48 +2,25 @@
> [...]
> -    })
> -    (fetchpatch {
> -      name = "CVE-2016-4074.patch";
> -      url = https://patch-diff.githubusercontent.com/raw/stedolan/jq/pull/1214.diff;
> -      sha256 = "1w8bapnyp56di6p9casbfczfn8258rw0z16grydavdjddfm280l9";
> -    })
> -  ]
> -    ++ stdenv.lib.optional stdenv.isDarwin ./darwin-strptime-test.patch;

Are you sure these patches can just be removed for 1.6?
