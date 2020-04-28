From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: 3.1.0 -> 3.1.1
Date: Tue, 28 Apr 2020 09:26:43 +0000
Message-ID: <86136.c620489455@nixpkgs.nixlore.dev>
In-Reply-To: <86136@nixpkgs.nixlore.dev>
References: <86136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86136#issuecomment-620489455
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @Profpatsch: Is the `withTests` stuff still necessary? Can I drop it, or is there something you'd like done with it?

The `withTests` can be replaced by putting the test into `passthru.tests` and making it a `runCommand` instead of a string. `withTests` is a primitive that I never got around to upstreaming.
