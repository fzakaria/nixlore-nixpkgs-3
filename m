From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages potentially breaking version parsing
Date: Wed, 31 Aug 2016 17:09:31 +0000
Message-ID: <18162.c243833084@nixpkgs.nixlore.dev>
In-Reply-To: <18162@nixpkgs.nixlore.dev>
References: <18162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18162#issuecomment-243833084
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that and would normally agree with it - but in this case it's not just about "what should it look like", there are actual Nix internals relying on the package name format that is used. In this case, it's highly likely that using prefixes like `git` will break the upgrade process down the road.

I think this discussion is more akin to "should we allow comments in a JSON file" (which would break compatibility with parsers), than to "should we use newlines in a certain way".
