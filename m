From: "Xitonight" <Xitonight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sesh: 2.34.0 -> 2.38.0
Date: Wed, 16 Dec 2026 07:01:21 +0000
Message-ID: <600090.c7762191522@nixpkgs.nixlore.dev>
In-Reply-To: <600090@nixpkgs.nixlore.dev>
References: <600090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600090#issuecomment-7762191522
X-GitHub-Login: Xitonight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216070121.Mq8FWEmC-q4vQ0Y__OWL0lumPPpeVHnktSHW92bhPIk@z>

> Build is failing on macOS in a sandbox due to the `github.com/joshmedeski/sesh/v2/links.TestMarkdown` test requiring network access (loopback at [::1] and 127.0.0.1)
> 
> Build is failing outside the sandbox due to the mocks for rex detecting my locally installed rex and failing the assertion that `rex` is arg 0, where instead tests on my machine have `/Applications/Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex` as arg 0 instead
> 
> Looks like this is best resolved as an upstream fix for the rex tests, as well as potentially allowing network access in the build for the loopback addresses

@t-monaghan i am unable to work on a fix for MacOS, would you please open a PR on sesh's gh yourself?
