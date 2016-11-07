From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Separate NixOS lib and nixpkgs lib
Date: Mon, 07 Nov 2016 02:20:48 +0000
Message-ID: <19153.c258733101@nixpkgs.nixlore.dev>
In-Reply-To: <19153@nixpkgs.nixlore.dev>
References: <19153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19153#issuecomment-258733101
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this change would have made sense when nixpkgs and NixOS were in separated repository.

As it was only linked in the description and easy to miss, bellow is the quote from @edolstra comment that motivated this PR:

> I don't think we should move the NixOS testing stuff to the non-NixOS part of Nixpkgs. They're NixOS-specific after all.

I do agree with that, but I think that it could be useful to have some NixOS specific functions easily available from external projects, like testing related functions.

Making a NixOS specific library that could be imported with `import <nixpkgs/nixos> {}; lib.callTest` felt like a good solution for this.
In this process, it made sense to also move NixOS specific parts of the nixpkgs lib to that library.

I hope this can help to clarify the motivation.
