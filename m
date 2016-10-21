From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.loeOf: treat <elem> as [<elem>]
Date: Fri, 21 Oct 2016 05:01:41 +0000
Message-ID: <19670.c255294026@nixpkgs.nixlore.dev>
In-Reply-To: <19670@nixpkgs.nixlore.dev>
References: <19670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19670#issuecomment-255294026
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that having `loeOf` can be confusing. It should be marked as deprecated, so no new uses are introduced.

It's only valid use case is to add support for lists to _existing_ options without breaking existing code.
I think it's better than having `either [ elem (listOf elem) ]` in various places because it's error prone (see initial motivation for this change).
