From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libreoffice build broken in master
Date: Thu, 25 Aug 2016 14:32:57 +0000
Message-ID: <17954.c242408988@nixpkgs.nixlore.dev>
In-Reply-To: <17954@nixpkgs.nixlore.dev>
References: <17954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17954#issuecomment-242408988
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If someone is going to dig through that behemoth of a compile, start with 5.1.4 (https://www.libreoffice.org/about-us/security/advisories/cve-2016-4324/).

Is it even about compile? It is just a test failure, most often the 
problem is lacking something esoteric needed for proper rendering
(fontconfig changes can easily create such problems), some such tests
are just commented using sed, because we lack any idea what the proper
fix for the problem is — you can also comment this test out.

I hope to have time tomorrow to look at this test, probably kill it and
check that the result builds, but feel free to commit commenting out 
yourself (you cannot break it any further…)
