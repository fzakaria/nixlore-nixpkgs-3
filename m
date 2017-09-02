From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Sat, 02 Sep 2017 20:14:48 +0000
Message-ID: <27319.c326767071@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-326767071
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan Thanks for your examples, but that does not change my mind on refusing these changes. 


I discussed a bit with @peti, which roughly explained me that `.extend` is mostly used as a way to duplicate a package set with a different version, and replicate these modifications to the set of inputs of scoped packages.  Basically, this is a recursive `.override` on packages which carry the scope information of where it is coming from.  If we had a function for "re-scoping the dependencies used as inputs of a set of packages", and a function to "apply override recursively to a set of packages", then we could re-implement the `extend` function, except that we would not have the extra re-scoping that you are complaining about.

This is why I consider `extend` to be the problem, and thus this solution to be a work-around which adds more complexity, than what a proper fix, splitting the `extend` function would do.
