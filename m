From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargoSnapshot: Add package
Date: Thu, 18 Sep 2014 10:15:16 +0000
Message-ID: <4074.c56019947@nixpkgs.nixlore.dev>
In-Reply-To: <4074@nixpkgs.nixlore.dev>
References: <4074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4074#issuecomment-56019947
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correctly me I'm wrong, but I think that, by default, rust does not link dynamically to rust libraries. That mean that it is not necessary to make sure libraries are not duplicated in nixpkgs. Actually, the libraries are not required to be in nixpkgs, their fetching is just a part of the building process.

So, since libraries are just compilation details of application (in some way), both options have the same effect in term of the way nixpkgs is organised. Considering that, the two options seem to be:
- a tool to convert a Cargo.lock into a bunch of fetchgit calls, and a way to turn that bunch of nix repositories into something cargo can consume
- a tool that calls "cargo fetch" then makes the result non-deterministic (by removing the useless files that contain timestamps, essentially).

The second option seems more "future proof", since cargo is designed to handle more than just git at some point.

Do you agree with that analysis, especially the fact that libraries won't be in nixpkgs anyway?
