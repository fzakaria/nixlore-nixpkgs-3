From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run patchShebangs function also in patchPhase
Date: Tue, 31 Jul 2018 18:57:59 +0000
Message-ID: <5368.c409330846@nixpkgs.nixlore.dev>
In-Reply-To: <5368@nixpkgs.nixlore.dev>
References: <5368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5368#issuecomment-409330846
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, doing this sounds risky for cross because the build system might be copying some scripts verbatim to `$out` and those will now contain paths to buildPlatform packages.

Maybe we could just close the issue, given that the status quo has worked fine for four years since the opening of this ticket?
