From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Thu, 23 Feb 2023 15:48:49 +0000
Message-ID: <79303.c1442014023@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-1442014023
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think the distinction in the above 2 posts matters for what I'm proposing:
> 
> That if there's a cleaner way to pass something to the build system, use that instead of the NIX_CFLAGS_COMPILE hack.

It does. Given that build systems are complicated, messy, and when they change they change more dramatically than the actual code, `NIX_CFLAGS_COMPILE` is actually the clean option. That's why `buildInputs` first of all does that, and then maybe possibly some hooks pass stuff for build systems.
