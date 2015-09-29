From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: http-parser doesn't build with sandbox enabled
Date: Tue, 29 Sep 2015 20:19:56 +0000
Message-ID: <10091.c144180386@nixpkgs.nixlore.dev>
In-Reply-To: <10091@nixpkgs.nixlore.dev>
References: <10091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10091#issuecomment-144180386
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify, we can add sandbox exceptions for "legitimate behavior" that happens during a regular build. But every thing we open up is another potential source of nondeterminism, so I'd urge us not to just start adding exceptions to fix errors, but rather to look at the root of the error to see why it wants to learn something about the system it's running on (since there's almost never a legitimate case for a build to know about its host)
