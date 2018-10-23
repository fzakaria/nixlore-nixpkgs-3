From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rng-tools: 5 -> 6.6, jitterentropy: init at 2.1.2
Date: Tue, 23 Oct 2018 20:30:51 +0000
Message-ID: <48843.c432407847@nixpkgs.nixlore.dev>
In-Reply-To: <48843@nixpkgs.nixlore.dev>
References: <48843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48843#issuecomment-432407847
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the thorough review!

Do we add `enableParallelBuilding = true` for all packages if it doesn't seem to cause problems?

No, upstream enables everything by default if it sees that the dependency is installed. I disabled the nistbeacon because I don't want to make people's entropy pool unsuitable for cryptography without them knowing because that's probably what they would want to use this for.
Yeah, I thought about disabling jitterentropy by default, too, because I'm not entirely convinced it's numbers are of the same quality as the other hardware random sources. I'll disable it and ask the maintainers of both projects if they think it's safe to use.
