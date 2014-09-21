From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Case-sensitivity of package name
Date: Sun, 21 Sep 2014 07:19:09 +0000
Message-ID: <4099.c56291428@nixpkgs.nixlore.dev>
In-Reply-To: <4099@nixpkgs.nixlore.dev>
References: <4099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4099#issuecomment-56291428
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better ask that for particular cases.

In any case, we certainly don't want to allow two packages that only differ in case, as that would be far too confusing. CC @edolstra: I suggest we do allow case as a kind of decoration/highlighting, like e.g. what ntfs on windows does :-) That is, `nix-env` would perform searching and update-matching on names case-insensitively, but it would still allow any cases and show them as specified by the package. _(That's a nix repo question, in fact, but coordination with nixpkgs is needed. Trivial to implement in nix-env, I expect.)_
