From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs performance regression
Date: Wed, 04 Mar 2015 21:54:08 +0000
Message-ID: <3594.c77257918@nixpkgs.nixlore.dev>
In-Reply-To: <3594@nixpkgs.nixlore.dev>
References: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-77257918
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another big regression: `nix-env -qa` on the 14.12 branch takes 1.89s on my system, but 3.03s on master. More than 50% increase.

With `nix-env -qa --out-path`, it's even worse: up from 13.4s to 34.0s, and max resident size going 861 MB to 1933 MB.

A quick git bisect points at 62bfe75d425b797dc299cecb1fba42580e86a5b1, but there may be other contributors.
