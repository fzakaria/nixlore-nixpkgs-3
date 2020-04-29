From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkcdpass: make available as application
Date: Wed, 29 Apr 2020 07:31:35 +0000
Message-ID: <85487.c621036734@nixpkgs.nixlore.dev>
In-Reply-To: <85487@nixpkgs.nixlore.dev>
References: <85487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85487#issuecomment-621036734
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your original method sounded reasonable,

The _method_, yes, but I should have checked the _result_. :see_no_evil:

> but I think tools would probably be a better location.

I've now rebased on current `master` and moved `xkcdpass` into the "TOOLS" section:
https://github.com/NixOS/nixpkgs/blob/39269244f156254c4f08110e5d8a45a6d876286b/pkgs/top-level/all-packages.nix#L502-L3134
(Near the end of the section, due to alphabetical ordering.)

After [force-pushing that modified change](https://github.com/NixOS/nixpkgs/compare/f448ba9f6b404e2314e784a9b2d8a15c30aa3871..39269244f156254c4f08110e5d8a45a6d876286b):
Result of `nixpkgs-review pr 85487` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- xkcdpass

> I wouldn't worry about moving the other one. It honestly doesn't matter terribly much.

Yeah, left `passwd` where it currently is.

@drewrisinger Please re-review.
