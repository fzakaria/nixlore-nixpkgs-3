From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.measurement: now python3 only
Date: Sat, 11 Jan 2020 20:50:19 +0000
Message-ID: <73122.c573353299@nixpkgs.nixlore.dev>
In-Reply-To: <73122@nixpkgs.nixlore.dev>
References: <73122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73122#issuecomment-573353299
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is currently failing on master in all variants:
https://hydra.nixos.org/eval/1564628?filter=measurement&compare=1564607&full=

On py2, it's failing because upstream no longer supports py2.  On py3, it's failing because it's missing  the patch on the `use_scm_version` stuff, and if that's fixed it'll fail on missing the `sphinx` build input and trying to download it.  I've rebased this PR and confirmed it fixes all issues, though if there are better ways to do so please let me know.

@GrahamcOfBorg build python3Packages.measurement
