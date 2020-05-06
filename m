From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.ldap is broken
Date: Wed, 06 May 2020 11:32:08 +0000
Message-ID: <86305.c624595960@nixpkgs.nixlore.dev>
In-Reply-To: <86305@nixpkgs.nixlore.dev>
References: <86305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86305#issuecomment-624595960
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, #87004 is only about removing the test that already failed for months, and adding a deprecation notice to the module.

Without tests, we're flying blind and don't notice breakages, so I consider it appropriate to warn users about this fact, assuming they use it in production.

I can't judge on how advanced the NixOS tests are, but If you use the module and want it to keep working, having a simple, passing vm test that doesn't reach deep into module internals should be the best way forward here.
