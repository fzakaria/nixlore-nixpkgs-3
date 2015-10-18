From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris won't find libgmp when linking compiled binaries
Date: Sun, 18 Oct 2015 19:36:15 +0000
Message-ID: <10450.c149041109@nixpkgs.nixlore.dev>
In-Reply-To: <10450@nixpkgs.nixlore.dev>
References: <10450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10450#issuecomment-149041109
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idris did have `gcc` and `libgmp` available at the time it was built, but apparently it didn't record the paths necessary to reach those tools. :disappointed:. Maybe this can be fixed by patching the source code. The alternative is to wrap the Idris binary with a script that sets up the proper environment.
