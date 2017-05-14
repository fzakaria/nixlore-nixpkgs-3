From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.6 depends on ld at run-time
Date: Sun, 14 May 2017 14:01:33 +0000
Message-ID: <25763.c301315370@nixpkgs.nixlore.dev>
In-Reply-To: <25763@nixpkgs.nixlore.dev>
References: <25763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25763#issuecomment-301315370
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @FRidh Hmm, this sounds problematic to me. If upstream says "requires one of {ld,objdump,gcc} to run as intended", I don't think we should say "no, it doesn't" in the name of closure sizes. Especially not because it is easy to go unnoticed; Python devs may think "we already have a dependency on ld, so we can use it in this other place for this other feature as well", and then we might have another thing that silently fails at run-time on NixOS.
To me, it seems like an upstream problem that when they want the Python distribution to be lightweight, they should minimise their dependencies.

These are not hard dependencies. If they were, they would either require them already at build-time or at the least cause an error when none were found during run-time.

> @FRidh I don't understand this part, what do you mean here? It (Python 3.6) ... would require a Python interpreter?

Fixed it. I meant I do not think we should wrap the interpreter to add these tools to PATH.
