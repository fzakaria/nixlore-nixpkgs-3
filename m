From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix parsing @args.rsp compiler arguments
Date: Tue, 13 Jun 2017 13:07:32 +0000
Message-ID: <25205.c308109631@nixpkgs.nixlore.dev>
In-Reply-To: <25205@nixpkgs.nixlore.dev>
References: <25205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25205#issuecomment-308109631
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be affecting linking times of Haskell projects (which are being linked with gcc and as I understand always linked using response files - https://ghc.haskell.org/trac/ghc/ticket/8596). On a project that otherwise builds in under one minute (not including dependencies) this change adds over a minute of overhead. Would it be worth filing an issue, or would that kind of overhead not be considered substantial enough? Happy to provide an .rsp file I extracted during the build (36KB, ~ 500 lines).
