From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup.sh: substitute uses only valid bash names
Date: Fri, 29 Apr 2016 11:18:51 +0000
Message-ID: <14907.c215687068@nixpkgs.nixlore.dev>
In-Reply-To: <14907@nixpkgs.nixlore.dev>
References: <14907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-215687068
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Err nopenopenope.

This whole PR only _exists_ because that f\* stupid function silently ignores stuff. That’s the whole point. Everything that is not a bash variable is filtered out at https://github.com/NixOS/nixpkgs/pull/14907/files#diff-7a1764865f30c6cb4c22c2654ebe9a38R412 and leads to an _explicit_ crash.
