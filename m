From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prevent `mkIf`'s from being `//`'d, and co.
Date: Thu, 14 Nov 2019 02:49:31 +0000
Message-ID: <72949.c553699654@nixpkgs.nixlore.dev>
In-Reply-To: <72949@nixpkgs.nixlore.dev>
References: <72949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72949#issuecomment-553699654
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing a measurement on my system with 4 samples:
- Without this change the rebuild eval time is 5.99 (stddev 0.06)
- With this change it's 6.37 (stddev 0.04)

So that's about a 6% increase in evaluation time. Not sure if worth. It sure can prevent bugs, but the error message is really not that great, and 6% is kind of a lot. Wouldn't have to worry about that if https://github.com/NixOS/nixpkgs/issues/57477 was resolved
