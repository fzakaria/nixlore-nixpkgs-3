From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Fix naming conflict between Node and io.js packages
Date: Mon, 23 Feb 2015 11:05:43 +0000
Message-ID: <6531.c75523739@nixpkgs.nixlore.dev>
In-Reply-To: <6531@nixpkgs.nixlore.dev>
References: <6531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6531#issuecomment-75523739
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changing the bin prefix of nodejs breaks backward compatibility with nix-env.

I see that, but for the sake of consistency (and to avoid conflicts with other packages prefixed by `bin-`, I don't think `bin-` prefix is specific to Node?), I think this should be changed someday. Just a future improvement though, I'm not saying to break everything right now!

> bin can be null.

What does it means when a Node package have `bin = null`? It's not a library nor a binary? If I get it right, Node packages are a library by default (`bin = false`), and npm2nix sets `bin = true` if it also includes a binary (BTW most "binary" Node packages are also usable as a library).

Anyway, what to do when `bin = null`? No prefix for both Node and io.js packages (like currently implemented in the PR)?
