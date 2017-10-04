From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python "requests" package is not in scope for "influxdb" in NixOS 17.09
Date: Wed, 04 Oct 2017 11:47:22 +0000
Message-ID: <30053.c334130245@nixpkgs.nixlore.dev>
In-Reply-To: <30053@nixpkgs.nixlore.dev>
References: <30053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30053#issuecomment-334130245
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I can't reproduce your issue
2. https://github.com/barrucadu/nixfiles/blob/8eb210b3cb8aba5bb999be004ef7077358d447f6/hosts/lainonlife.nix#L158 is bad. You are setting `python3` in your copy of Nixpkgs to a specific Python environment. You shouldn't do that in the package set but e.g. in `environment.packages`
