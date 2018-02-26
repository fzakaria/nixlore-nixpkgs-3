From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jmeter: 3.3 -> 4.0
Date: Mon, 26 Feb 2018 09:04:36 +0000
Message-ID: <35655.c368433131@nixpkgs.nixlore.dev>
In-Reply-To: <35655@nixpkgs.nixlore.dev>
References: <35655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35655#issuecomment-368433131
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth Okay I refactored the package a bit, could you make another review pass?

Things done:

1) extracted `version` attribute
2) added test in checkPhase whether jmeter runs (I had to reorder the phases, true?)
3) prefixed some of the `bin/` scripts with the `jmeter-` prefix
4) wrapped the jmeter program because 4.0 checks JAVA_HOME anyway
