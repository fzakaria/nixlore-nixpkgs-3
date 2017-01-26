From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 17:15:44 +0000
Message-ID: <16654.c275449069@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-275449069
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be merged with the setuid wrapper so that we don't have to maintain two very similar programs

Merging the functionality is a sound request which is why I went to the (non-trivial) effort to update this to the point it is at now; why I did not make it a part of `setuid-wrapper` is because that doesn't seem right to call a wrapper program setting capabilities a "setuid wrapper". Is that not a form of technical debt?

Whether it's named `wrappers` or `permissionsWrappers` or `securityWrappers` doesn't really matter to me either, I was trying to fulfill the request to merge the functionalities.

The original pull request had them both separated, I originally felt that was better because it touched fewer parts of the ecosystem as it stood and that felt less risky but I'm trying to be as helpful as I can.

> This replaces two lines of code with 25 lines of code to apparently accomplish the same thing. That doesn't seem like an improvement...

Would you feel better about that if it were a convenience function with sane defaults?

[EDIT] your example of how to address this I like, I'll try to implement that.

> Why are security.permissionsWrappers.setcap and security.permissionsWrappers.setuid separate? Why not a unified security.wrappers options whose elements have a capabilities attribute.

Sure, I like the idea of merging it into `security.wrappers` and that sounds nice, I'll give it a go. Back in July when I first submitted this I didn't know as much about Nix as I do now and I was trying to desperately get something done for 16.09 since so many people wanted this (clearly, I think this was a good example of not rushing something).
