From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UIDs are not assigned for all service module users
Date: Wed, 10 Jul 2019 11:46:28 +0000
Message-ID: <60732.c510027542@nixpkgs.nixlore.dev>
In-Reply-To: <60732@nixpkgs.nixlore.dev>
References: <60732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60732#issuecomment-510027542
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So something I haven't considered yet is the use of `isSystemUser` for services. Then they can have a non-static uid in the range 400-499. 100 uid's is not a lot, but since this will only be used by services enabled by the user, this *might* be enough, but it's too close for comfort to me. A long running NixOS machine might have 100 services enabled over its years.

This was brought to my attention in https://github.com/NixOS/nixpkgs/pull/51947#discussion_r301742629
