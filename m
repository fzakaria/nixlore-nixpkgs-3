From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry2nix: init at 1.1.0
Date: Wed, 01 Jan 2020 12:21:00 +0000
Message-ID: <76646.c570048895@nixpkgs.nixlore.dev>
In-Reply-To: <76646@nixpkgs.nixlore.dev>
References: <76646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76646#issuecomment-570048895
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While this is true there is nothing that says we need to use uptreams lock files, throwing away upstream's lock-file and running poetry lock is imho perfectly fine.

This is a good idea I think. So long-term we need a way to regenerate (all) lock files and make them use the latest patch releases.

>  There are a lot of applications out there with complex dependency graphs that I will never package in nixpkgs without poetry2nix.

Clearly. For these kinds of applications it just does not make sense to use only the main packages set.

> We could also use poetry2nix to maintain the current python packages set.

We could start a thread about this on Discourse but I can tell you already now it will fail with version conflicts when resolving dependencies (locking). Like now a way is needed to handle such situation.
