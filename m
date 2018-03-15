From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Samsung printer (splix) - NixOS [doesn't work with stock ppd] v/s Raspbian [works - generates good ppd]
Date: Thu, 15 Mar 2018 10:58:13 +0000
Message-ID: <36876.c373337693@nixpkgs.nixlore.dev>
In-Reply-To: <36876@nixpkgs.nixlore.dev>
References: <36876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36876#issuecomment-373337693
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@husnoo Find out your current commit with `nixos-version` (look at the suffix), then clone nixpkgs repository (`git clone https://github.com/NixOS/nixpkgs`), checkout current commit (`git checkout commit_hash`), fetch my changes (`git fetch origin refs/pull/37048/head`) and cherry-pick my patch atop your current commit (`git cherry-pick 6b2d303b0624619c85377967d30fb00ab1cfc25e`). Then you can rebuild nixpkgs with `nixos-rebuild switch -I /path/to/repository`.
