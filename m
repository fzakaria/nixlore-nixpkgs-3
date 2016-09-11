From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Sun, 11 Sep 2016 07:02:52 +0000
Message-ID: <18380.c246165715@nixpkgs.nixlore.dev>
In-Reply-To: <18380@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#issuecomment-246165715
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp

I added a new commit to separate type names and descriptions.
That should address the problems that `name` ambiguity had.

I also changed the `fixupOptionType` in `lib/module.nix` to make it work with the type name and functor as it was relying on the type name only.

The check removed in the first commit is now restored in its original state (beside the second commit refactor).
