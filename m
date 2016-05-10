From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have official policy for deprecating packages
Date: Tue, 10 May 2016 14:07:29 +0000
Message-ID: <15357.c218168155@nixpkgs.nixlore.dev>
In-Reply-To: <15357@nixpkgs.nixlore.dev>
References: <15357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15357#issuecomment-218168155
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two scenario's:
1. The package is going to be removed but is still included. We want to present a warning, and should include the date/release that it will be removed. Maybe also include when this was decided.
2. The package has already been removed, and users might be surprised to see it gone. Here the user wants to know what is going on.

Possible solutions:
1. A `deprecate` function that present a standard message, and takes a derivation, dates, and possibly a custom message to be added.
2. A `deprecated` function that throws a message

I don't think you can always refer to a PR or commit, because typically that commit would be the deprecation/change itself.
