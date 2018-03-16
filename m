From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Fri, 16 Mar 2018 21:31:51 +0000
Message-ID: <36842.c373850664@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-373850664
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I find the NixOS tests problematic for many of the same reasons given by others here:

* They are flaky for reasons that have not been resolved for years
* They are very heavyweight
* They are very specific to a particular kind of environment (e.g. they don't validate darwin, or even linux on systems that don't have NixOS support yet)
* They are very hard to debug and reproduce errors in a different environment

I haven't looked at the specific solution here yet, but IMO separating out tests for NixOS proper (which make sense to require a NixOS system, probably in a VM when containers won't do) from tests of packages in nixpkgs makes a lot of sense. Do you have a suggestion for how we can achieve that?
